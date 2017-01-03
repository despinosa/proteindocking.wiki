% A Parallel Evolutionary Approach to the Molecular Docking Problem
% Daniel Espinosa-Galindo  \and Jesus Fernández-Flores \and Inés A. Almanza-Román \and Jorge L. Rosas-Trigueros \and Rosaura Palma-Orozco

# Introduction
The molecular docking of drug to protein structures is a key step in the rational approach to drug development. When binding certain small ligands to some larger biomolecule, great physical changes occur; the docked conformation shows a complementarity in energy and geometry [[@teodoro01]]. The molecular docking problem is defined as the process of searching ligands that bind to a protein in a geometrically and energetically acceptable way to both molecules. It has been formulated as an energy optimization problem through the posible ligand-protein conformations.

Specialized docking prediction algorithms can be used to face this problem. Any such algorithm would focus on finding the protein-ligand bound conformation with a minimum free energy, and do so in a computable time. This is relevant given the nature of the experiment; there is a practically incalculable amount of posible docking conformations.

The first molecular docking prediction systems used the Fast Fourier Transform to achieve an efficient representation of the search space [[@bajaj11]]. More recently, other systems have employed biochemical knowledge of the docking process to assess the predictions; these systems include representations of the molecules' shape and physicochemical information [[@geppert10]].

In present day, molecular docking is usually approached as an optimization problem. Parting from the molecular structure of two biomolecules, the protein and the ligand, the most stable bound conformation is to be found. This implies that its free energy is mininum, so an intuitive heuristic presents to find the naturally occuring conformation.

On one hand, a scoring function has to selectively discriminate valid from invalid conformations, based on their total free energy. This function is to be minimized by an exploratory algorithm, at which point the predicted docking conformation has been found. Since in nature a protein-ligand pair tends to always find the same conformation, an ideal exploratory algorithm for this end would need to robustly obtain the global optimization of the objective function.

The presented work aims to propose a solution to the docking problem from an approach in which both the protein and the ligand are considered rigid. This case appears in living organisms, for example, in transport proteins or neurotransmitters [[@klotz74]]. The project is a computational tool to predict the ligand to protein molecular docking, considering certain geometrical and energetical restrictions through the use of evolutionary and parallelization techniques.



# Methodology
The proposed solution consists in a modular multiplatform system implemented in the Python 2.7 platform. It is distributed as an add-on to the popular molecular structure visualization program PyMOL [[@pymol16]]. As an auxiliary tool, the de-facto molecular dynamics simulation package, GROMACS [[@szilard15]], is used to obtain the free energy in any proposed conformations, so to have an heuristic to optimize. The problem is then optimized by a Genetic Algorithm (GA) following the Age Layered Population Structure (ALPS) model [[@hornby09]], which presents a parallel nature and accomodates the requirements of the problem.

## Docking problem representation
The molecular docking problem is commonlly seen as an exploratory optimization problem in a five dimensional real-valued space. Three of the variables correspond to the traslation of a molecule in respect of the other, while the remaining two represent the relative rotation of the molecules in respect to a reference. [[@garzon09]]

The system recieves as a description of the problem the atomic structures of the molecules to be docked, along with a topology file required by the GROMACS to compute the free energy.

The problem is encoded then as a five-value floating precision array, as mentioned before. A typical Python installation uses floating precision of 53 bits, which would give a total of $(2^{53})^6 \approx 5.34 \cdot 10^{95}$ posible combinations. This high precision permits to explore practically all of the search space, and makes evident the impossiblility to exhaustively search for the best solution since the amount of them approaches a gogol.

As mentioned earlier, the scoring function to be minimized is the potential energy in a given proposed state given that the bound conformation that appears in nature has the minimum energy. The energy is obtained by generating the atomic structure corresponding to the proposed conformation to then perform the potential energy calculation through _pipe_ Inter-Process Communication (IPC) to GROMACS binaries.

### Limiting exploration to preidentified cavities.
The prediction system was initially developed aiming for a more limited search, in which a set of previously identified cavities of the protein is given as an input. The format of the input file is as stablished by external binding site prediction tool LISE [[@xie12]]. Both the execution time and the accuracy of the results are dramatically better in this implementation, allowing for quick assessments when performing in a drug screening kind of scenario, given that the target protein structure has to be previously processed by LISE or otherwise analyzed. 

This version of the system is throughly documented in the full report [[@self16]], although the current focus of development is around an autonomous free search.


## Optimization algorithm: ALPS GA
Given the nature of the problem and the importance of finding consistently the global optimum, an adequate optimization algorithm would need to be robust and exhaustive, additionally to the implicit concerns for efficiency and correctness. For this reasons the Age Layered Population Structure model was selected.

ALPS was designed with the goal of reducing premature convergence and has shown to achieve better, more consistent results than other techniques.  ALPS differs from other EAs in that it segregates the population into multiple layers using a novel measure of age, and it reduces premature convergence by introducing a new group of randomly generated individuals at regular intervals. This approach can be thought of as combining multiple, independent search runs that are done sequentially into a single, multi-layered meta-run [[@hornby09]].

The ALPS model consists in executing a population-based optimization technique in several semi-independent _layers_, each with its own population. An _age_ concept is introduced, describing the number of iterations for which the information of each solution has been present. Individuals born from recombination have the age of their older parent, while the ones created randomly start with age 0; for each iteration that they remain as candidate solutions, their age increases by 1.

The population is then arranged in islands according to age limits. Each layer holds solutions up to a certain age in its population and when a solution reaches the limit, it migrates to the next layer. During the population recombination phase of each iteration in a layer, the candidate solutions to be combined are taken from the union of the populations of the current layer and the previous one.

The genetic algorithm, on the other hand, is a canonical GA. The algorithm parts from a randomly generated population of individuals which encode a candidate solution in an array-like manner. Each iteration begins with the selection of individuals to be used as parents then on the recombination stage. Lastly the population is replaced from the original parents population and the newly created one and used as a starting point for the next generation.

Figure \ref{flow} shows the overall sequence of steps of the algorithm. The main interactions with the actual population layers are shown as the non-continous lines; dotted for read and dashed for write operations. It is worth noting that in the first layer, since it has no previous layer to select parents from, the population ages uniformly and periodically migrates in its entirety during redistribution; at this point a new fully random one is generated.

![Flowchart of the optimization algorithm. \label{flow}](papers/alpsga.png)

The parameters in Table \ref{params} were set as they were found performing best during testing. This considering, in the following order, computation time, diversity across layers and within the population islands, feasibility to be run on consumer hardware, previous theoretical calculations and quality of resulting predictions. They can be manually reset through a configuration file.

-------------------------------------------------------------------------------
    Parameter         Description
-------------------   ---------------------------------------------------------
$\mathrm{age}_        Age limit for the first layer (layer zero).
\mathrm{max}^0$

$\mu$                 Number of individuals in each population.

$\mathrm{rate}_       Rate at which mutations occur in the recombination
\mathrm{mutation}$    stage.

$\mathrm{ratio}_      Ratio of the members of the population obtained from 
\mathrm{crossover}$   crossover.

$\mathrm{scheme}_     Age distribution scheme to be used.
\mathrm{aging}$

$\mathrm{iter}_       Iteration hard limit for the algorithm.
\textrm{max}$

$n_{layers}$          Number of ALPS layers to be parallelly executed.
-------------------------------------------------------------------------------

Table: Variable parameters for ALPS GA. \label{params}

Among the most particular ones is the age limit on the first layer $\mathrm{age}_\mathrm{max}^0$. This is relevant since, as mentioned previously, when it is reached, the population is replaced by new randomized individuals and thus implies the rate at which fully random information is introduced to the algorithm. It's important to keep this relatively low in order to avoid stagnation when reaching a population with a locally optimum feature set.

Also this parameter along with the overall aging distribution scheme $\mathrm{scheme}_\mathrm{aging}$ gives the actual limits on all the layers. Besides being used by the ALPS model, these limits influence the selection pressure in each layer, as detailed in Sect. \ref{selection.}. The available distribution schemes are: linear, polynomial, exponential and Fibonacci, as proposed in the literature [[@hornby09]]. The number of layer to be run $n_{layers}$ can be seen as a derived parameter to be set accordingly to the desired age bounds and iteration hard limit $\mathrm{iter}_\textrm{max}$.

In addition to this ALPS specific parameters, the quality of the results is heavily dependent on the population size $\mu$, but so is the computation time. On the other hand, the remaining standard GA parameters, mutation rate $\mathrm{rate}_\mathrm{mutation}$ and crossover ratio $\mathrm{rate}_\mathrm{mutation}$ tend to have more defined values for problems like the present one.

There is a complex interaction between this concepts in the algorithm and the probability of finding the global optimum relies on fitting the ALPS specific parameters along with the population size, according to the search space and computation time requirements.

### Selection.
The selection method used is the tournament selection, chosen due to its low computational complexity and the ease to adjust the selective pressure or elitism by simply varying the tournament size. A varying pressure is used in each layer to generate greater variety in the first layers and a more elitist selection as approaching to the last one.

From the literature [[@goldberg91]], once the best possible solution exists in the population of a GA with tournament selection, a method for calculating the takeover time is known. This is the number of iterations needed for the best solution to take over the entire population, i.e. the population consists solely of clones of this best individual.

\begin{equation} \label{known}
t_\mathrm{takeover} = \frac{1}{\ln n_\mathrm{tourn}} (\ln \mu + \ln (\ln \mu)),
\end{equation}

where the desired takeover time $t_\mathrm{takeover}$  is given by (\ref{known}) and $n_\mathrm{tourn}$ is the number of individuals to participate in each tournament.

Then the variable pressure is achieved by proposing a desired takeover time in funciton of both the age limit in the layer $\mathrm{age}_\mathrm{max}$ and the overall iteration limit $\mathrm{iter}_\mathrm{max}$: <!-- , as shown in (\ref{proposed}). -->

\begin{equation} \label{proposed}
t_\mathrm{takeover} = \frac{\mathrm{iter}_\mathrm{max}}{\mathrm{age}_\mathrm{max}}.
\end{equation}

This results in a relaxed, high diversity selection in the lower levels and a more elitist selection throughout each of the higher layers. Also, the quotient balances each layer's requirements with the limit of iterations actually available to explore the search space.

From (\ref{known}), the required tournament size for each layer:

\begin{equation} \label{result}
n_\mathrm{tourn} = (\mu \ln \mu) ^ {t_\mathrm{takeover}^{-1}} = (\mu \ln \mu) ^ {\frac{\mathrm{age}_\mathrm{max}}{\mathrm{iter}_\mathrm{max}}}.
\end{equation}

### Replacement.
From the reviewed replacement methods [[@self16]], the proposed version, $\lambda + q \mu$, was selected. The parameter $\mathrm{ratio}_\mathrm{crossover}$ (Table \ref{params}) is used to define the proportion of individuals to be taken in an elitist manner from the original population as $q = 1 - \mathrm{ratio}_{crossover}$, while the rest are obtained from crossover.

### Parallel implementation.
Being an island population model, ALPS is of a parallel nature. Each population layer executes a semi-independent version of a GA with eventual migrations between layers. In this work, the layers were implemented as threads.

As shown in Fig. \ref{flow}, there are only two kinds of interaction between population layers: when taking the pool of individuals from which selection occurs; and when redistributing the layer population according to its age limit. To maintain consistency, thread synchronization at this points had to be added. This was achieved through an event-oriented approach, described in pseudocode in Algorithm \ref{pseudo}.

\begin{algorithm}
  \caption{Per layer ALPS GA parallel execution}\label{pseudo}
  \begin{algorithmic}[3]
    \While{\textbf{not} $\Call{StopCondition}$ }
      \State $pool \gets thisLayer.population + \Call{Copy}{prevLayer.population}$
      \State \textbf{signal} $event::copied$
      \State $offspring \gets \Call{Reproduce}{pool}$
      \State $offspring \gets \Call{Mutate}{offspring}$
      \State $\Call{Sort}{offspring}$ \Comment{calculate and sort individuals according to score} \label{sort}
      \State \textbf{wait} $event::copied$ \textbf{from} $nextLayer$
      \State \textbf{wait} $event::replaced$ \textbf{from} $prevLayer$
      \State $thisLayer.population \gets \Call{Elitism}{offspring,\,thisLayer.population}$
      \State $\Call{Redistribute}{thisLayer.population}$
      \State \textbf{signal} $event::replaced$
    \EndWhile
  \end{algorithmic}
\end{algorithm}

<!-- \begin{algorithm}[caption={Per layer ALPS GA parallel execution.}, label={pseudo}]
begin
 while not finished do
  set pool := this_layer.population + copy(prev_layer.population)
  signal event::copied
  set offspring := reproduce(pool)
  set offspring := mutate(offspring)
  do sort(offspring) // calculate and sort individuals according to score
  wait event::copied from next_layer
  wait event::replaced from prev_layer
  set this_layer.population := elitism(offspring, this_layer.population)
  do redistribute(this_layer.population)
  signal event::replaced
end
\end{algorithm}
 -->
By far, the most computationally costly stage of the algorithm happens at line \ref{sort}, since the score of each individual is calculated just in time it is required during the sorting. The proposed synchronization allows for this step run fully parallelly while ensuring the uniform execution of all threads.

## Technical details
The prevalent Python implementation, CPython comes with a severe limitation on threaded applications due to its Global Interpreter Lock (GIL). The GIL prevents execution of Python bytecode by several threads at once, since CPython's memory management is not thread-safe. I/O operations block and can be effectively parallelized on threaded applications and is the main use of such approach. [[@python-gil15]]

The main workaround to exploit muli-core systems with Python consists in using multiple processes as opposed to threads; using the `multiprocessing` module instead of `thread`. One drawback is that independent process do not typically share a state and the information passing between them must happen through explicit messaging, which can add up to a considerable IPC overhead.

Other alternative, and the one used in the present project is to use Python to run specialized and fast extensions or external programs that can be executed parallelly outside the Python interpreter. The internal representation of the atomic structures is handled with the Bioinformatics package `Biopython` [[@cock09]], which in turn uses C/Fortran scientific computing extension `NumPy`. Also, as mentioned in Sect. \ref{methodology}, for each GA fitness evaluation, the proposed atomic structure is outputted as a file for the software GROMACS to perform the energetic analysis. This two considerations allow for more efficient use of a multi-threaded environment.

On the other hand, interfacing through file system to GROMACS implies a heavy I/O load and can lead to a storage access bottleneck. This issue is easily circunvented with the use of a form of in-memory file system, e.g. open source `tmpfs` on GNU/Linux or Dataram's _RAMDisk_ on Windows. Since the prediction software works on the host platform temporary directory, it would suffice to point this directory to the in-memory file system, also sparing the storage device of unnecessary wear.



# Results
To evaluate the validity of the predictions, the system was tested with a set well studied cases on the aided search implementation
. "The Geometry of the Reactive Site and of the Peptide Groups in Trypsin, Trypsinogen and its Complexes with Inhibitors" is available in the Protein Data Bank with the identifier 3PTB [[@pdb-3ptb]]. Both the presented software and an equivalent secuential implementation were executed in an 8 core desktop PC running Windows 10 Pro with a native GROMACS installation.

The variable parameters for the ALPS GA (Table \ref{params}) were set mainly empirically as shown in Table \ref{values}.

Both the execution time and the accuracy of the results are dramatically better in the aided search implementation, 

            Parameter                        Value
-----------------------------------   ------------------
$\mathrm{age}_\mathrm{max}^0$         3
$\mu$                                 35
$\mathrm{rate}_\mathrm{mutation}$     0.1
$\mathrm{ratio}_\mathrm{crossover}$   0.8
$\mathrm{scheme}_\mathrm{aging}$      Fibonacci
$\mathrm{iter}_\textrm{max}$          200, 25 for aided
$n_{layers}$                          10, 4 for aided

Table: Values for the variable parameters in Table \ref{params}. \label{values}

Figure \ref{plot} shows the evolution of the score of the best individual throughout the execution of the algorithm.

![Convergence plot for the 3PTB test case. \label{plot}](papers/plot.png)

The proposed docked conformation is shown in Fig. \ref{structure}, along with the one observed in nature. The backbone of the protein is represented as a wireframe, while the full atomic stucture of the ligand is shown for both conformations. It is notable that the prediction for this test case did not produce the expected outcome.

![Visualization of the predicted docked conformation (green, left) and the expected one (orange, right) for the 3PTB test case. \label{structure}](papers/structure.png)

To gauge the performance gain of a parallel implementation, the presented system was compared to a sequential equivalent implementation, as described by Table \ref{performance}. The computation time was almost threefold in the secuential variant, while only averaging at 8% less CPU usage and resulting, as expected, in similarly accurate predictions.

-------------------------------------------------------------------------------
Metric                          Presented system        Secuential equivalent
------------------------------- ----------------------- -----------------------
Execution time                  3h 53m 24s              11h 00m 20s

Average CPU usage               22%                     14%

Score of the best prediction    $-9133 \:               $-9157 \:
                                \mathrm{kJ / mol}$      \mathrm{kJ / mol}$
-------------------------------------------------------------------------------

Table: Performance evaluation of the system against an equivalent sequential implementation. \label{performance}



# Conclusion
Molecular docking is a key unsolved problem in Bioinformatics with important aplications in modern drug design. The present work incorporates knowledge from diverse disciplines, mainly Evolutionary Computing, Operating Systems, Parallel Computing, Computer Graphics and Bioinformatics to propose an efficient solution to this well defined problem within Biology.

Results were mixed, with the free search version underperforming. While this is currently the primary aim of the project, the aided search alternative displays an effectiveness of 75% successful predictions.

Being an auxiliary system, this rate of success is quite satisfactory and can be a great aid to assess the viability of a proposed drug. This allows for quick assessments when performing in a drug screening kind of scenario, given that the target protein structure has to be previously processed by LISE or otherwise analyzed.

Regardless, work remains to be done in the objective function, since it currently doesn't seem to fully reflect the behavior observed in nature. The introduction of some local search using Molecular Dynamics simulations is also being considered to refine the free search process.

Performance on the other hand is better than originally expected, even when running on suboptimal hardware [[@self16]]. Convergence is fast and robust, achieving consistently the best considered solution throughout several executions, thanks to the ample search achieved with the methods presented. The reduction in the execution time of the parallel variant is within the expected; since the layers don't start simultaneously, the intuitive expectation of an ideal ten fold performance gain wouldn't be realistic.



# References

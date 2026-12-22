{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Conceptual Operating Model: 
A Conceptual Operating Model serves as a strategic framework for the enterprise, directing its functional division of labor to fulfill its missions and purposes.This model provides an ideal configuration of key Operating Domains and their value-added behaviors (Value Streams) to deliver enterprise Business Outcome Events.Unlike a reflection of the current state of operations, a Conceptual Operating Model envisions the ideal operation landscape. It is a blueprint for the optimal functioning of Business Operations.While it is sometimes referred to as a  business capability  model (see Gartner reference below), a Conceptual Operating Model is not to be confused with a Business Capability Map. Despite their shared aim of framing business operations, they are different tools and serve distinct purposes:a) A Business Capability Map is used to frame the services that business operations aimed to provide to internal or external customers. This aspect is often termed the  WHAT  in the architecture landscape.b) A Conceptual Operating Model is used to frame the strategic way the enterprise should  function  to fulfill these Business Capabilitys. This aspect is often termed the  HOW  of the architecture landscape.Its important to recognize that these HOW and WHAT aspects are contextual and should be viewed in conjunction with the Conceptualization Levels classifications. For example, the Conceptual Operating Model is seen as the  HOW  at the Conceptual level, but is considered as the  WHAT  at the Resource level.

Documentation : https://framework.sysfeat.com/pages/19dc1a30555649d9.htm

External references:
  Russell Ackoff - System of concepts - FunctionalDivisionOfLabor: ../resources/external-references/Ackoff-1971-Towards-a-system-of-systems-concepts.pdf#FunctionalDivisionOfLabor
  OMG - UAF - View - Operational Views: https://www.omg.org/spec/UAF/1.2/Beta1/DMM/PDF#page=50
  UCF Glossary - Business Model: https://compliancedictionary.com/term/6683
  Gartner - business-capability-modeling: https://www.gartner.com/en/information-technology/glossary/business-capability-modeling
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}
module SysFEAT.C-SOF.sysfeat-domain-19dc1a30555649d9 where -- ========== Conceptual Operating Model

open import SysFEAT.C-SOF.sysfeat-domain-07e72dd55ecc888a public -- Enterprise Glossary
open import SysFEAT.SOF.sysfeat-domain-02af0a4b5a182417 public -- SOF - System Operating Framework
open import SysFEAT.R-SOF.sysfeat-domain-d670b6155ffe8bb1 public -- B-SOF - Business Resource Operating Pattern
open import SysFEAT.SOF.sysfeat-domain-0c450d696a031e95 public -- Systemic and Conceptualization Levels
open import SysFEAT.SOF.sysfeat-domain-c30bd1505a5d97f9 public -- Architecture Assets and Properties

open import SysFEAT.C-SOF.c8b2238961e5385a public -- Conceptual Operating Asset
open import SysFEAT.C-SOF.57dfc5f555093444 public -- Value Stream
open import SysFEAT.C-SOF.7c4094d2552717db public -- Business Function
open import SysFEAT.C-SOF.9810b060551137d0 public -- Operating Domain
open import SysFEAT.C-SOF.f97e3119632b25f8 public -- Conceptual Behavior
open import SysFEAT.C-SOF.f97e3146632b266e public -- Conceptual Interaction Scenario
open import SysFEAT.C-SOF.f97e3e30632b31c1 public -- Conceptual Ecosystem
open import SysFEAT.C-SOF.f97e4315632b38d5 public -- Conceptual Environment Scenario
open import SysFEAT.C-SOF.219162176786411d public -- Conceptual Service Interface
open import SysFEAT.C-SOF.08d17cde678a2b47 public -- Business Partner
open import SysFEAT.C-SOF.08d181af678a2d51 public -- Customer
open import SysFEAT.C-SOF.08d180d4678a2c8f public -- Supplier
open import SysFEAT.C-SOF.4efc703b6ae4991a public -- Customer Segment
open import SysFEAT.C-SOF.63828cb767e23ec9 public -- Conceptual Operating Connection
open import SysFEAT.C-SOF.dd268f2868a08150 public -- Business Capability
open import SysFEAT.C-SOF.7c4097c855271c8e public -- Conceptual Environment
open import SysFEAT.C-SOF.dd269a5468a09a74 public -- Conceptual Business Rule
open import SysFEAT.C-SOF.21916383678642d1 public -- Conceptual Outcome Event
open import SysFEAT.C-SOF.21918fed6786592c public -- Conceptual Event
open import SysFEAT.C-SOF.cb94ec53681855c2 public -- Conceptual Asset
open import SysFEAT.C-SOF.7c40987055271d04 public -- Conceptual Agent

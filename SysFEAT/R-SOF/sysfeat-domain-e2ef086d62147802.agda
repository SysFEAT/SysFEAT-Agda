{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

R-SOF - Resource System Operating Model: 
The R-SOF - Resource System Operating Model domain is a conceptualization level that comprises abstract entities that belong to the physical space and comprise Human resources,  Software resources, Hardware resources and natural resources. Unlike Conceptual entities (which are independent of physical implementation), Resource entities represent tangible or operational abstractions. Resource entities constrast with  Conceptual entities, which abstract from any physical implementation.This level is sometimes referred to as the  Organic Level  because it deals with functional, real-world elements. For example:.  Vision  is a Conceptual entity, abstract in nature..  Eye  is a Resource entity, representing its physical realization (e.g., human eyes, batrachian eyes, etc.). However,  Eye  remains an abstract resource since it encompasses multiple concrete implementations.The Resource conceptualization level models how a Resource Agent Type operates/functions within its Resource Operating Ecosystem to produce Resource Outcome Events.It includes Resource Agent Types, Resource Action Process Typees, Resource Service Interfaces, Resource Rules, Resource Capabilitys, Resource Outcome Events.

Documentation : https://framework.sysfeat.com/pages/e2ef086d62147802.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}
module SysFEAT.R-SOF.sysfeat-domain-e2ef086d62147802 where -- ========== R-SOF - Resource System Operating Model

open import SysFEAT.SOF.sysfeat-domain-d6cd2c8b5ab98da5 public -- Information Assets
open import SysFEAT.SOF.sysfeat-domain-02af0a4b5a182417 public -- SOF - System Operating Framework
open import SysFEAT.R-SOF.sysfeat-domain-2b58a67a5eec0662 public -- Data Assets
open import SysFEAT.SOF.sysfeat-domain-0c450d696a031e95 public -- Systemic and Conceptualization Levels
open import SysFEAT.SOF.sysfeat-domain-c30bd1505a5d97f9 public -- Architecture Assets and Properties

open import SysFEAT.R-SOF.79910b2f6b2473d5 public -- Resource Behavior MetaClass
open import SysFEAT.R-SOF.e2ef095b62147bf9 public -- Resource Action Process Type
open import SysFEAT.R-SOF.e2ef091962147ad7 public -- Resource Agent Type
open import SysFEAT.R-SOF.7d337d67628134c5 public -- Resource Interaction Process
open import SysFEAT.R-SOF.fe1c24fa6788036e public -- Individual Resource Operating Asset
open import SysFEAT.R-SOF.fe1c250d678803b6 public -- Individual Resource Behavior
open import SysFEAT.R-SOF.fe1c231267880201 public -- Individual Resource Agent
open import SysFEAT.R-SOF.fe1c24e567880326 public -- Individual Resource Process
open import SysFEAT.R-SOF.1e25543e6b303283 public -- Resource Operating Connection Type
open import SysFEAT.R-SOF.dd265414689f5987 public -- Resource Capability
open import SysFEAT.R-SOF.9bec9fbf66fb0d6f public -- Resource Asset Type
open import SysFEAT.R-SOF.1144c2cf6b1f66db public -- Resource Agent MetaClass
open import SysFEAT.R-SOF.6a70c0b36787698c public -- Resource Outcome Event
open import SysFEAT.R-SOF.6a70c0c8678769d3 public -- Resource Event
open import SysFEAT.R-SOF.f8e62fc5621fdcf4 public -- Resource Operating Environment
open import SysFEAT.R-SOF.f8e68967621ff519 public -- Resource Operating Environment Scenario
open import SysFEAT.R-SOF.f8e64b51621dd3f3 public -- Resource Operating Ecosystem
open import SysFEAT.R-SOF.f8e61da0621db6fa public -- Resource Operating Asset Type
open import SysFEAT.R-SOF.0185cd936221bd72 public -- Resource Behavior Type
open import SysFEAT.R-SOF.7991e0146b236379 public -- Individual Resource Asset
open import SysFEAT.R-SOF.6a70c21067876cd8 public -- Resource Service Interface

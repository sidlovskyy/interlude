/// <reference types="react-scripts" />

declare namespace NodeJS {
  interface ProcessEnv {
    REACT_APP_RPC: string;
    REACT_APP_INTERLUDE_DIAMOND_ADDRESS: string;
  }
}
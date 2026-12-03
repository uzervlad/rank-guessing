export type ApiSession = {
  id: number;
  title: string;
  started_at: string;
  ended_at: string | null;
  allow_comments: boolean;
  no_replay: boolean;
};

export type ApiSessionExtended = ApiSession & {
  submissions: number;
  guesses: number;
};
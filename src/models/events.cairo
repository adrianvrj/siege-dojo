use starknet::ContractAddress;

#[derive(Copy, Drop, Serde)]
#[dojo::event]
pub struct MatchCreated {
    #[key]
    pub match_id: u64,
    pub team_a_attacker: ContractAddress,
    pub team_a_defender: ContractAddress,
    pub team_b_attacker: ContractAddress,
    pub team_b_defender: ContractAddress,
}

#[derive(Copy, Drop, Serde)]
#[dojo::event]
pub struct MoveCommitted {
    #[key]
    pub match_id: u64,
    #[key]
    pub round: u8,
    #[key]
    pub role: felt252,
}

#[derive(Copy, Drop, Serde)]
#[dojo::event]
pub struct MoveRevealed {
    #[key]
    pub match_id: u64,
    #[key]
    pub round: u8,
    #[key]
    pub role: felt252,
}

#[derive(Copy, Drop, Serde)]
#[dojo::event]
pub struct RoundResolved {
    #[key]
    pub match_id: u64,
    #[key]
    pub round: u8,
    pub vault_a_hp: u32,
    pub vault_b_hp: u32,
}

#[derive(Copy, Drop, Serde)]
#[dojo::event]
pub struct MatchFinished {
    #[key]
    pub match_id: u64,
    pub winner_team: u8,
}

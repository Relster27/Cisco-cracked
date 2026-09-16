
const initialState = [];

const reducer = (state = initialState, action) => {
    const newState = {...state}
    
    switch (action.type) {
        
        case 'USERS_FETCH': {
            
            return action.payload.list
        }

        default: {
            break;
        }
    }
    return newState;
};

export default reducer;


const initialState = [];

const reducer = (state = initialState, action) => {
    switch (action.type) {

        case 'HOSTS_FETCH': {
            return action.payload.list
        }

        default: {
            return state;
        }
    }
};

export default reducer;

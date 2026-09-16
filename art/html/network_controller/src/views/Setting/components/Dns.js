//---------------------------------------------------------------------------//
// Import
//---------------------------------------------------------------------------//

import React from 'react';
import TextField from '@material-ui/core/TextField';
import Save from './Save';

//---------------------------------------------------------------------------//
// Component
//---------------------------------------------------------------------------//

const Component = (props) => {
    
    const [payload, setPayload] = React.useState(props.settings.dns);

    const handleChange = (event, props, key) => {
        let newState = {...payload};
        newState[key] = event.target.value;
        setPayload(newState)
    };

    return (
        <>
            <form>
                <div>
                    <TextField 
                        id='setting-dns-domainName'
                        label='Domain Name' 
                        fullWidth
                        value={payload.name}
                        style={{marginBottom: 10}}
                        onChange={event => handleChange(event, props, 'name')}
                    />
                </div>
                <div>
                    <TextField 
                        id='setting-dns-primaryServer'
                        label='Ip Address' 
                        fullWidth
                        value={payload.ipAddress}
                        style={{marginBottom: 10}}
                        onChange={event => handleChange(event, props, 'ipAddress')}
                    />
                </div>
            </form>
            <Save {...props} payload={{dns: payload}}/>
        </>
    );
};

//---------------------------------------------------------------------------//
// Export
//---------------------------------------------------------------------------//

export default Component;

//---------------------------------------------------------------------------//
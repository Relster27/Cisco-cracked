//---------------------------------------------------------------------------//
// Import
//---------------------------------------------------------------------------//

import React from 'react';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';
import { faDesktop, faCog } from '@fortawesome/free-solid-svg-icons';
import { library } from '@fortawesome/fontawesome-svg-core';
import { useHistory } from 'react-router-dom';

import Card from '@material-ui/core/Card';
import CardHeader from '@material-ui/core/CardHeader';
import CardContent from '@material-ui/core/CardContent';

import Content from './Content';

//---------------------------------------------------------------------------//

library.add(faDesktop, faCog);

//---------------------------------------------------------------------------//
// Component
//---------------------------------------------------------------------------//

const Component = (props) => {
    
    let history = useHistory();

    const navigate = () => {
        history.push('host');
    };

    return (
        <Card
            role='contentinfo'
            aria-label='Hosts inventory'
        >
            <CardHeader
                style={{
                    color:'white',
                    background: '#1e714c'
                }}
                avatar={
                    <FontAwesomeIcon 
                        icon='desktop' 
                        size='lg' 
                        fixedWidth style={{color:'white'}}
                    />
                }
                title='Host'
                action={
                    <button
                        id='dashboard-host-navigate-btn'
                        onClick={navigate} 
                        style={{
                            cursor:'pointer',
                            width: 40,
                            height: 30,
                            background: 'none',
                            borderRadius: 5,
                            border: '1px white solid',
                            float:'right',
                            position: 'relative',
                            top: 5,
                            right: 3
                        }}
                        role='button'
                        aria-label='manage hosts'
                    >
                        <FontAwesomeIcon 
                            icon='cog'
                            size='lg'
                            style={{
                                color: 'white'
                            }}
                        />
                    </button>
                }
            />
            <CardContent>
                <Content {...props} />
            </CardContent>
        </Card>
    );
};

//---------------------------------------------------------------------------//
// Export
//---------------------------------------------------------------------------//

export default Component;

//---------------------------------------------------------------------------//

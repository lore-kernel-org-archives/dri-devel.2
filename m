Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06C6A606A333
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 00:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c+BNXIOR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C35910EACE;
	Wed, 23 Dec 2026 00:25:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC86110E4F2;
 Wed, 23 Dec 2026 00:24:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797985500; x=1829521500;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:mime-version;
 bh=yfYKnojYhMDhXsDbwjzu+zD2w/yG1bgRdsK4kAmhCO0=;
 b=c+BNXIORQMZ6mTuZltNWJE3M+/Hk+AhwykNkPTeDJ4TSNAnjNAUMAnom
 Src+y6L7SKYwaBmMSKSuwKrbJH7tlKJXSGTzbxIRlyWd4Di9k3j++jc7T
 sjZ296TxDXxhnk+AGc3mDueYOevNane0CkP5mmeElfHp2pyQnvDjeZ02x
 J9tiY4W2YPlFp6sZmso5/m+8+Udwe309v76Qcw/Ea3gYJ6pcM085dUfSE
 ZDtXzakY/bCRu5kfW5Wol/BoeefkwLkefYolp48KjuHhx24itPqYWqGi4
 C9N5ht2G4Z0Fox+1jqSoOpUSzi3nDxBpZa57XVg0B0ove2xBdz9Jk1m1Y Q==;
X-CSE-ConnectionGUID: uirswAOjTVm3VcWfAh4+3A==
X-CSE-MsgGUID: 4tiO5WTESM2Qku5KYZQqaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6962873"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208,217";a="6962873"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 16:24:55 -0800
X-CSE-ConnectionGUID: 9HNrDNpQR3ifE0fTSTawuA==
X-CSE-MsgGUID: UYxvAE37RFuNm6Klz13dxA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208,217";a="19103304"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 16:24:54 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 16:24:54 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 16:24:53 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.13) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 16:24:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oKAAa8kZhuJnIp/aklFL3pr1hCryGWoOAHrE4G+l5DRE+XumtbJ50vwd5c7RwGO407Rkc9oui1pIo2i/2RTcqKubQJL9hqbAyxOBMxS91+dLhTqWMeht3XQT0gdSndgQEWvef85k3HmLvMZFTcH1tJmrmLUJ+FiQ38dKmIKOB9jbp3BmcGvi/CcW1D+nAyfQJtbTiFFO4RKWBK7T47s7x9FJqqF76TTkyRIv27C206Bu6UJ/7/ahcy0thm8FngrkfDhm7QflaSv3s5R6LaLzlbSiD1Go2abziJKKBZP2ZiYImwEzZZ/DKWRCcdKpnFyPKmnX6yEfbbiFbpWOwHs7NA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yfYKnojYhMDhXsDbwjzu+zD2w/yG1bgRdsK4kAmhCO0=;
 b=YrP9J+gxoEGrhbBxrHBJylpWAtNo2MhvTALDVtvo6DbyBNmxfl+oA8txcPghszq0CtFt4niNHQVCSqZbDwfa5V1Q57XO9g7WqFVdzah6oCzvSZaZf4LzKGH7Aze2FQNl9OzJeLhVWh9S9TU4t5pyIhX48vx8AfG0z9QYfby5q+8So8tp3tEuLxtM/4s/1M7ClLpk+Qu9NUUJQ7hh0P8+uUxngg2Fp4oIn9wbnzXxv3UnM1QjKK6jw0USAz8uVdchaxs51foKoyPhD5vUdAFwaBGSdeS1JQqWxBvr1Z/QjSkpBvoYBMefa5npnTOtg/r7k26GGT0MW1pD+oSDUNyEiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SA2PR11MB4985.namprd11.prod.outlook.com (2603:10b6:806:111::8)
 by BYAPR11MB929424.namprd11.prod.outlook.com (2603:10b6:a02:84::28)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 00:24:51 +0000
Received: from SA2PR11MB4985.namprd11.prod.outlook.com
 ([fe80::4fb4:c6d2:2c42:1e4f]) by SA2PR11MB4985.namprd11.prod.outlook.com
 ([fe80::4fb4:c6d2:2c42:1e4f%7]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 00:24:50 +0000
Content-Type: multipart/alternative;
 boundary="------------LXeDfQrLpRxd087zxW5dmIDy"
Message-ID: <787b1b43-e769-4ee1-aaa3-d9224a22fe0a@intel.com>
Date: Tue, 22 Dec 2026 16:24:49 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] drm/xe/gsc: reload GSC FW after S3 when proxy init
 failed
To: Ward Vandewege <ward@jhvc.com>, <intel-xe@lists.freedesktop.org>
CC: <dri-devel@lists.freedesktop.org>, <julia.filipchuk@intel.com>,
 <matthew.brost@intel.com>, <thomas.hellstrom@linux.intel.com>,
 <rodrigo.vivi@intel.com>
References: <20261218035631.6263-1-ward@jhvc.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261218035631.6263-1-ward@jhvc.com>
X-ClientProxiedBy: SJ0PR05CA0035.namprd05.prod.outlook.com
 (2603:10b6:a03:33f::10) To SA2PR11MB4985.namprd11.prod.outlook.com
 (2603:10b6:806:111::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA2PR11MB4985:EE_|BYAPR11MB929424:EE_
X-MS-Office365-Filtering-Correlation-Id: f40d1a2f-830f-40b2-f1c7-08df608b2856
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|5023799004|6133799003|8096899003|13003099007|22082099003|18002099003|260925022911599003|260925021311599003|260925021911599003|261022105027099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026121527099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: Pot8ZB0aA77q01HNsrHBUmdQ9erqaxTfU6N+hNBdGf/zLUbY7IRykshPiC85WbR0vCjczxJuHcfhhhNV4sSJMEMIfEgd9CY0WUVp4e4TmqgxL7KwFjNouN5jQvVgudhy7VujWna0SEyyQMcPh5f+jrsgsebvoGh/22QBv4876Cw9paKonWH1zI3CWoGJGL67LSRayOGPQT3KHHozySd3+nAYztJS7UlnGX6FkcpYYAZ2loDszmENOnL12PWvnNWTNyiB/VK1j7/Y2nLCd1zLPm5MbPlcaLh1yoghkDWmj4j/plggcInVt1627zjahAkaxCzangnRyWvWfDAw442GUH6TR9tr4GUQHIpg3iqPMdhK3up4P6rVmMXzKYBvQEsurSQgONRerwTT7nztlKfnUjehVSfL/IgvOvGAOb1c28KuDJ2kW+xfHh1SFa5TBHZBCwVwFVZWMen848KRQZfrYU1Zm56aUEWnxxHU4pEj2OxZTvjmUB2lOZ0Wh6nps9xNQEDbBph4F4y4chjpyPyFQii5/iPKPg0U9f3lHM8i9oZWN2RfG06sdFP99b4hmfyYH2fdpwaYy+/dbkBsRxN3EQJ2EhLQOOOOecH8lkhNj1Id3mbuYJV3ZxCnw3FyzUL2
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR11MB4985.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(5023799004)(6133799003)(8096899003)(13003099007)(22082099003)(18002099003)(260925022911599003)(260925021311599003)(260925021911599003)(261022105027099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026121527099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?L0pYcm1PbVVrNDFtdEFDTEllUmp4MWtqWGIrd0dCanpyek05WGllT2pkZWlt?=
 =?utf-8?B?am1IRUtJWWtQYWxyd21BRFdXbXk2c0JUc2tMcGNFMHlCV1hLVldDV1FBek1T?=
 =?utf-8?B?VjNVUlRLMklUR3lFL3Q3bTd2bWZJSzR1MVRHelZoaWZwaHRDNi9YOUhSVlpQ?=
 =?utf-8?B?RGgrd0JEWWo4VDlrb3Z3V1I4M1p6K1I1Tm01REE4MEhtVVJVLzZ5cGhmTk9u?=
 =?utf-8?B?dXJqTFI2TSt0RmhKQit1TnhVZHJDVURCdFpsK2w3UnNOazYrZENjNEJQYjBD?=
 =?utf-8?B?SHR3LzRma3k3dTdDQ0pSVHdRM05uTnp5dE4zenFZOUlRMy9NNnVzZUJLbU1H?=
 =?utf-8?B?SXZqd3BZQjFsR05uc1NlREViZjFiZzR4a1d1WVd0QmRsbXJZU2JHeDNxK2RE?=
 =?utf-8?B?djl1RjloWTI4Rlh2dkJYSElxcExHZ05MTXNmS3hJVnJLOTMvS25RS3RZTlRE?=
 =?utf-8?B?LzJTMkFKMys0aVZEWjRWTEZvYVhweVBDa3I3TC82K1M2dFlnbDhkdys4Z1Bv?=
 =?utf-8?B?V3RCOS90SkJ3b2FCSUxlWU0yMG84b1FoYms1V1BKSWI2MFZYZEgyL3AxbE43?=
 =?utf-8?B?ek9ubXhoNlU0TDVOelNjamJUQWhlVUN5WjI0WnY3ZWJUand5QnRkSFpGMkhI?=
 =?utf-8?B?OVBIVVJOeXRIN2tHaEtWSGFPd3RNSVFWQnA5MUJDWWt1dVBQWU9MbzNobWNW?=
 =?utf-8?B?UDNsNEpWWEFRSlp5bEZsVVpDbUIrYVVOeUxBUk5VSTRsSXB5UGwwdFBEYllz?=
 =?utf-8?B?TFhDQ1MzdS9wVUphb3gyT0FEclRXbmNsdWs3ak03bFBxcEhld2s3WGJRdVY5?=
 =?utf-8?B?am9pMG5lazIrU09wa1NTNmhEdEh0RWtiQUJwUEN4K05RMXFxS05Mb1U1NDV4?=
 =?utf-8?B?S0YxMFpXd1ZhTlJDK1NiVjNXUHlIVGkyRHFhOXJzYzBpRXZXekgwTi9HU0lq?=
 =?utf-8?B?STd4ZzVtQi91Y2dpU2lUSzRhNXk5SDM5cEZ1NlBoaWFPRFBTZjU1eUlWd0lL?=
 =?utf-8?B?OU5EMElXVzBLVUY5ZlRJNW5uYklFd29kd1BKMnJSNzlFVGlzYkphSXIxYm1I?=
 =?utf-8?B?OWZXYXhrWFFvVko3aHFrdG1pMkpBN25URGZ6TzBnaWE0MVV0MjhaZGlGbE9V?=
 =?utf-8?B?MGx4NlRnWnR4YUc3U0t5eHNCbmdSdWtiaU90Unc1SHJTKzR0T05meGtJSlRB?=
 =?utf-8?B?RklKVG9oRytmOHZ1c0tjaWlmTjNwRFRGOU1XYi9TWktYWFdlOWt4RUdnMEhM?=
 =?utf-8?B?SjdHbWUra0lvazg0SHM0eFZURk9yV0FrellpYzNyRmNpYlphd20yU1RWbGYv?=
 =?utf-8?B?blQrMzZzUGd6V2NzaE9BWUFULzdPZCtYWXNNRGFrOEtDTVVESW9hdGdjTkN3?=
 =?utf-8?B?aDYrdjBueWJoaEc0K0NYZ25saDJjKzF1b2huMlhTNFJlN0ViSFZwQ1g4bVEr?=
 =?utf-8?B?SmN0d3JuWHRZYlRCb1lHaytzZUdzd2hJYkttdGJvY0VpckM4eEdQMTJmNHRU?=
 =?utf-8?B?bVU3U3FaM2hPcnNxbmMwTU9LSUQyTEVORjJHcllXUWxSOG5kYU1vUDdZdUM0?=
 =?utf-8?B?V1VlRFU0cU0zMDRzUnpZa3ZkMnF5Qlk5SHN1NDduZ1h0VVhHbzBjcDlMcHlD?=
 =?utf-8?B?OW9QRzJ5VWJvSENLeFR1WWpzTy93bldEU1hiWm04bVBHOHpwRlZyYnJDWkJo?=
 =?utf-8?B?cXkxQlgvM0JUSEVYN0UyejBtZXArMk51TUxSVCtzQTV0QWxyRGtLRW5RcDBI?=
 =?utf-8?B?OXdDbkhQWWFPVmg2ekVlblAvbWovTkZqWkl6ZkZlcW5zRUZYQWdxUjdGV3Jt?=
 =?utf-8?B?T3k2ZXpQNU1kN0tCSVQxeUFhVnZ6TWdYKzFqZWl3L0dMMWhqTUtubDd2a3F3?=
 =?utf-8?B?cFZXSm9EbkRpMDBxUDJkWDlaTUZVRlEvNEtHU29tYXhmUWVBRjYwLzhEbThC?=
 =?utf-8?B?VzZnSDBnaXp1NVc1TVRGc2ZqQ1FKM01ZSCtBZnhwN21jRU8rZDVtVEIya0pS?=
 =?utf-8?B?WUUxaDFaNFlRUWtZeTVpMlpwQWw2V1JlbEtyRVFlL3NncWFWMzF2L2xQZ1VE?=
 =?utf-8?B?dHVPajN2c3dZUlpmalYrb0dGeFdJL3krMDFSSEEvUXIxSk1uam9QUlNUTmtr?=
 =?utf-8?B?eDdZS0wzOCt5TUxucjIyZGcyVW11d2pTb0ZOajA4WkgrOUVsRGJaSStsR1dq?=
 =?utf-8?B?NU9RU1h1V3V6Q2xEZmgxZHQ4eFpZUFNzNmtReDFLNFJsK2hsZG82VG1KNHJp?=
 =?utf-8?B?SnJ2M3R4RHBva0NNZ25lWnBDbDF3OXptNUcrNDhyclBJeFEvMlJMdmg4ZXZ2?=
 =?utf-8?B?d1RXWFh3N1JiWVBkdzkvRWdDR3NXVW1aNVFtdng2RWdiODJuWHVaZ0MvQXZX?=
 =?utf-8?Q?JBdwHcJmQ2qq5Sko=3D?=
X-Exchange-RoutingPolicyChecked: KpBNYVtpkwit+BBmmy33rlZUzW3bafJugrG87DXA94CmeE7/Bt4SM9Xa6tBLFAQNv5gyRmCS3jm/HefHKgnROSCjBoGrwhM1ON7gYklJFHFZ96cByU754Y6qIJa4beSYysNFXoCbOx6CAwDZu55SATxv53SRvq0QZCeb2b+pTLuX0MGdW47YPluL0GDjf7dDrUUs0zdPYWk6uY6ZxoJGJdwZQyuhOLTdd7nb5D5LOohQ0U9zdtVIDWK+jBinDYMjjfn5l3u1CyC3d2LfX0EQs9FqNhvex1bp+3Ecc1YC0YFuCnyZqRcfI1IhL7SVLiEg6eszc00QcxZcZdX1TTDTgg==
X-MS-Exchange-CrossTenant-Network-Message-Id: f40d1a2f-830f-40b2-f1c7-08df608b2856
X-MS-Exchange-CrossTenant-AuthSource: SA2PR11MB4985.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 00:24:50.5673 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wboJ3j1+8fkLRrLzKMjQAISeA4uchUSnyzBQdbA46iBMzTGD1JS4aLw+ZWCzHcqj4f8JXbu4uhS5ZkX1wUFw2ojnY7uW2GdTvUpVd2aj+Ow=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BYAPR11MB929424
X-OriginatorOrg: intel.com
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------LXeDfQrLpRxd087zxW5dmIDy
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/17/2026 7:56 PM, Ward Vandewege wrote:
> On Meteor Lake, media GT1 requires GSC firmware to be loaded in hardware
> for MC6 (gt-c6) entry. When GSC proxy initialization fails on boot (e.g.,
> missing mei_gsc_proxy, unbound MEI, passthrough, or firmware-disabled
> Intel ME), gsc_work() marks &gsc->fw as XE_UC_FIRMWARE_LOAD_FAIL.
>
> Unlike lighter GT resets or D3hot, ACPI S3 (deep) powers down the media
> tile on iGPUs and resets GSC hardware (HECI1 FWSTS1 returns to 0). On
> resume, xe_gsc_load_start() currently returns early on
> xe_uc_fw_is_in_error_state(&gsc->fw), leaving media GT1 pinned in gt-c0
> (0% gt-c6) and preventing CPU package C-states deeper than PC2.
>
> Track proxy initialization failure separately in gsc->proxy.init_failed
> (protected by gsc->lock). When gsc->fw is in error solely due to a
> prior proxy failure and HECI1 FWSTS1 reports that the GSC hardware is
> back in reset, allow xe_gsc_load_start() to reload GSC firmware while
> skipping proxy initialization on subsequent reloads and updating the
> stale comment in xe_gsc_load_start().
>
> Keep &gsc->fw in XE_UC_FIRMWARE_LOAD_FAIL across proxy-failed reloads so
> PXP readiness queries continue returning -EIO and concurrent GT resets
> cannot overwrite the error state, track in-flight reloads with
> gsc->proxy.reload_in_progress / reload_done so xe_gsc_stop_prepare()
> and xe_gt_sanitize_freq() wait or defer appropriately, and clear
> gsc->proxy.init_failed if a subsequent gsc_upload() fails.
>
> Fixes: 2160f6f6e3cf ("drm/xe/gsc: Do not attempt to load the GSC multiple times")
> Closes:https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9965
> Signed-off-by: Ward Vandewege<ward@jhvc.com>
> ---
> v3:
> - Keep &gsc->fw in XE_UC_FIRMWARE_LOAD_FAIL during proxy-failed post-S3
>    reloads (returning early from the error-state branch in
>    xe_gsc_load_start()) so PXP readiness queries continue returning -EIO
>    and concurrent GT resets cannot overwrite LOAD_FAIL (Sashiko).
> - Track in-flight proxy-failed reloads with gsc->proxy.reload_in_progress
>    and reload_done under gsc->lock so xe_gsc_stop_prepare() waits cleanly
>    and xe_gt_sanitize_freq() does not lift WA_22019338487 prematurely
>    (Sashiko).
> - Clear gsc->proxy.init_failed on gsc_upload() failure (and return -ENODEV
>    on -EEXIST when proxy failed), and reset proxy reload state in
>    xe_gsc_reinit() (Sashiko).
> - Avoid redundant unlocked XE_UC_FIRMWARE_LOAD_FAIL write when gsc->fw is
>    already in error state (Sashiko).
>
> v2:
> - Drop xe_gsc_proxy_component_bound() and never re-attempt proxy init
>    after a prior proxy init failure (Daniele).
> - Drop redundant gsc->proxy.init_failed = false reset (Daniele).
>
> Tested v3 on drm-tip (01d648a3f72a) on a Meteor Lake-P laptop (8086:7d55,
> NovaCustom V56, Dasharo v1.0.1) across two consecutive S3 cycles: GT1
> gt-c6 ~100% and CPU PC8 ~69-78% after both resumes, with clean HuC
> re-authentication and GSC reload without proxy.
>
> Note: My address is not yet on the CI allowlist, so Patchwork will not
> auto-trigger CI; a manual retest from a Patchwork project owner would be
> appreciated once v3 looks good.
>
> Note: An AI coding assistant was used to assist with source analysis and
> drafting; all drm-tip builds, S3 cycles, and hardware measurements were
> run and verified on physical hardware by the author.
>
>   drivers/gpu/drm/xe/xe_gsc.c       | 132 +++++++++++++++++++++++++++---
>   drivers/gpu/drm/xe/xe_gsc.h       |   1 +
>   drivers/gpu/drm/xe/xe_gsc_types.h |  10 +++
>   drivers/gpu/drm/xe/xe_gt.c        |   3 +-
>   4 files changed, 132 insertions(+), 14 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_gsc.c b/drivers/gpu/drm/xe/xe_gsc.c
> index 8edb8cee3cbd..567a7fc94063 100644
> --- a/drivers/gpu/drm/xe/xe_gsc.c
> +++ b/drivers/gpu/drm/xe/xe_gsc.c
> @@ -187,6 +187,14 @@ static int gsc_fw_is_loaded(struct xe_gt *gt)
>   			      HECI1_FWSTS1_INIT_COMPLETE;
>   }
>   
> +static bool gsc_fw_is_in_reset(struct xe_gt *gt)
> +{
> +	u32 fwsts1 = xe_mmio_read32(&gt->mmio, HECI_FWSTS1(MTL_GSC_HECI1_BASE));
> +
> +	return REG_FIELD_GET(HECI1_FWSTS1_CURRENT_STATE, fwsts1) ==
> +	       HECI1_FWSTS1_CURRENT_STATE_RESET;
> +}
> +
>   static int gsc_fw_wait(struct xe_gt *gt)
>   {
>   	/*
> @@ -265,8 +273,13 @@ static int gsc_upload_and_init(struct xe_gsc *gsc)
>   	struct xe_gt *gt = gsc_to_gt(gsc);
>   	struct xe_tile *tile = gt_to_tile(gt);
>   	unsigned int fw_ref;
> +	bool proxy_failed;
>   	int ret;
>   
> +	spin_lock_irq(&gsc->lock);
> +	proxy_failed = gsc->proxy.init_failed;
> +	spin_unlock_irq(&gsc->lock);

Why do we need locking around gsc->proxy.init_failed? 
gsc_upload_and_init is called from a work queued by xe_gsc_load_start, 
so those can't race. The only other user I see is xe_gsc_reinit, which 
is only running post-flr, and we should already be making sure that the 
worker is not running at that point (xe_device_suspend calls gt_suspend 
prepare which eventually reaches xe_gsc_wait_for_worker_completion).
If there really is a risk of parallel execution that I am not seeing, 
then just reading the value under lock will not work because the value 
might change right after we release the lock.

> +
>   	if (tile->primary_gt && XE_GT_WA(tile->primary_gt, 14018094691)) {
>   		fw_ref = xe_force_wake_get(gt_to_fw(tile->primary_gt), XE_FORCEWAKE_ALL);
>   
> @@ -285,10 +298,20 @@ static int gsc_upload_and_init(struct xe_gsc *gsc)
>   	if (tile->primary_gt && XE_GT_WA(tile->primary_gt, 14018094691))
>   		xe_force_wake_put(gt_to_fw(tile->primary_gt), fw_ref);
>   
> -	if (ret)
> +	if (ret) {
> +		if (ret == -EEXIST)
> +			return proxy_failed ? -ENODEV : -EEXIST;
> +
> +		if (proxy_failed) {

This could use a comment to explain why we clear the proxy.init_failed 
in this case

> +			spin_lock_irq(&gsc->lock);
> +			gsc->proxy.init_failed = false;
> +			spin_unlock_irq(&gsc->lock);
> +		}
>   		return ret;
> +	}
>   
> -	xe_uc_fw_change_status(&gsc->fw, XE_UC_FIRMWARE_TRANSFERRED);
> +	if (!proxy_failed)
> +		xe_uc_fw_change_status(&gsc->fw, XE_UC_FIRMWARE_TRANSFERRED);
>   
>   	/* GSC load is done, restore expected GT frequencies */
>   	xe_gt_sanitize_freq(gt);
> @@ -299,9 +322,19 @@ static int gsc_upload_and_init(struct xe_gsc *gsc)
>   	if (xe_huc_is_authenticated(&gt->uc.huc, XE_HUC_AUTH_VIA_GUC))
>   		xe_huc_auth(&gt->uc.huc, XE_HUC_AUTH_VIA_GSC);
>   
> +	if (proxy_failed) {
> +		xe_gt_info(gt,
> +			   "GSC FW reloaded without proxy (previous proxy init failed)\n");
> +		return -ENODEV;
> +	}
> +
>   	ret = xe_gsc_proxy_start(gsc);
> -	if (ret)
> +	if (ret) {
> +		spin_lock_irq(&gsc->lock);
> +		gsc->proxy.init_failed = true;
> +		spin_unlock_irq(&gsc->lock);
>   		return ret;
> +	}
>   
>   	xe_gt_dbg(gt, "GSC proxy init completed\n");
>   
> @@ -372,10 +405,27 @@ static void gsc_work(struct work_struct *work)
>   
>   	if (actions & GSC_ACTION_FW_LOAD) {
>   		ret = gsc_upload_and_init(gsc);
> -		if (ret && ret != -EEXIST)
> -			xe_uc_fw_change_status(&gsc->fw, XE_UC_FIRMWARE_LOAD_FAIL);
> -		else
> +		if (ret && ret != -EEXIST) {
> +			if (!xe_uc_fw_is_in_error_state(&gsc->fw))
> +				xe_uc_fw_change_status(&gsc->fw, XE_UC_FIRMWARE_LOAD_FAIL);
> +		} else {
>   			xe_uc_fw_change_status(&gsc->fw, XE_UC_FIRMWARE_RUNNING);
> +		}
> +
> +		spin_lock_irq(&gsc->lock);
> +		if (gsc->proxy.reload_in_progress) {
> +			gsc->proxy.reload_in_progress = false;
> +			complete_all(&gsc->proxy.reload_done);
> +			spin_unlock_irq(&gsc->lock);
> +
> +			/*
> +			 * Restore WA_22019338487 freq cap once the post-S3
> +			 * reload has finished (whether it succeeded or failed).
> +			 */
> +			xe_gt_sanitize_freq(gt);
> +		} else {
> +			spin_unlock_irq(&gsc->lock);
> +		}
>   	}
>   
>   	if (actions & GSC_ACTION_SW_PROXY)
> @@ -408,6 +458,7 @@ int xe_gsc_init(struct xe_gsc *gsc)
>   	gsc->fw.type = XE_UC_FW_TYPE_GSC;
>   	INIT_WORK(&gsc->work, gsc_work);
>   	spin_lock_init(&gsc->lock);
> +	init_completion(&gsc->proxy.reload_done);
>   
>   	/* The GSC uC is only available on the media GT */
>   	if (tile->media_gt && (gt != tile->media_gt)) {
> @@ -509,6 +560,17 @@ int xe_gsc_init_post_hwconfig(struct xe_gsc *gsc)
>   	return err;
>   }
>   
> +bool xe_gsc_reload_in_progress(struct xe_gsc *gsc)
> +{
> +	bool reloading;
> +
> +	spin_lock_irq(&gsc->lock);
> +	reloading = gsc->proxy.reload_in_progress;
> +	spin_unlock_irq(&gsc->lock);

Same issue with locking here, if there is an actual risk of racing here 
then we can't just lock read and unlock as the value might change after 
unlock.

> +
> +	return reloading;
> +}
> +
>   void xe_gsc_load_start(struct xe_gsc *gsc)
>   {
>   	struct xe_gt *gt = gsc_to_gt(gsc);
> @@ -518,15 +580,37 @@ void xe_gsc_load_start(struct xe_gsc *gsc)
>   		return;
>   
>   	/*
> -	 * The GSC HW is only reset by driver FLR or D3cold entry. We don't
> -	 * support the former at runtime, while the latter is only supported on
> -	 * DGFX, for which we don't support GSC. Therefore, if GSC failed to
> -	 * load previously there is no need to try again because the HW is
> -	 * stuck in the error state.
> +	 * On iGPUs, the GSC HW survives GT resets and D3hot, and at runtime is
> +	 * only reset by driver FLR or ACPI S3 (D3cold is only supported on DGFX,
> +	 * for which we don't support GSC). If GSC failed to load previously,
> +	 * only retry when it failed solely at proxy init and the HW is back in
> +	 * reset (e.g., after S3 resume) so media GT can re-enter MC6.
>   	 */
>   	xe_assert(xe, !IS_DGFX(xe));
> -	if (xe_uc_fw_is_in_error_state(&gsc->fw))
> +	if (xe_uc_fw_is_in_error_state(&gsc->fw)) {
> +		bool proxy_failed;
> +
> +		spin_lock_irq(&gsc->lock);
> +		proxy_failed = gsc->proxy.init_failed &&
> +			       !gsc->proxy.reload_in_progress;

It shouldn't be possible to be here while the worker is still running, 
so reload_in_progress should be guaranteed to be false at this point 
(and below).
Also, same question about locking for gsc->proxy.reload_in_progress as 
for gsc->proxy.init_failed.

> +		spin_unlock_irq(&gsc->lock);
> +
> +		if (!proxy_failed || !gsc_fw_is_in_reset(gt))
> +			return;
> +
> +		spin_lock_irq(&gsc->lock);
> +		if (!gsc->proxy.init_failed || gsc->proxy.reload_in_progress) {
> +			spin_unlock_irq(&gsc->lock);
> +			return;
> +		}
> +		gsc->proxy.reload_in_progress = true;
> +		reinit_completion(&gsc->proxy.reload_done);
> +		gsc->work_actions |= GSC_ACTION_FW_LOAD;
> +		spin_unlock_irq(&gsc->lock);
> +
> +		queue_work(gsc->wq, &gsc->work);
>   		return;
> +	}
>   
>   	/* GSC FW survives GT reset and D3Hot */
>   	if (gsc_fw_is_loaded(gt)) {
> @@ -561,6 +645,12 @@ int xe_gsc_reinit(struct xe_gsc *gsc)
>   	if (!xe_uc_fw_is_loadable(&gsc->fw))
>   		return 0;
>   
> +	spin_lock_irq(&gsc->lock);
> +	gsc->proxy.init_failed = false;
> +	gsc->proxy.reload_in_progress = false;
> +	complete_all(&gsc->proxy.reload_done);
> +	spin_unlock_irq(&gsc->lock);
> +
>   	return xe_uc_fw_reinit(&gsc->fw);
>   }
>   
> @@ -569,8 +659,24 @@ void xe_gsc_stop_prepare(struct xe_gsc *gsc)
>   	struct xe_gt *gt = gsc_to_gt(gsc);
>   	int ret;
>   
> -	if (!xe_uc_fw_is_loadable(&gsc->fw) || xe_uc_fw_is_in_error_state(&gsc->fw))
> +	if (!xe_uc_fw_is_loadable(&gsc->fw))
> +		return;
> +
> +	if (xe_uc_fw_is_in_error_state(&gsc->fw)) {
> +		if (!xe_gsc_reload_in_progress(gsc))
> +			return;
> +
> +		/*
> +		 * Wait for an in-flight proxy-failed post-S3 reload (FW upload
> +		 * and HuC auth) before stopping the GT so we neither reset
> +		 * mid-load nor stall waiting for proxy init that is skipped.
> +		 */
> +		if (!wait_for_completion_timeout(&gsc->proxy.reload_done,
> +						 msecs_to_jiffies(1000)))
> +			xe_gt_err(gt,
> +				  "failed to wait for GSC FW reload before uc stop\n");
>   		return;
> +	}
>   
>   	xe_force_wake_assert_held(gt_to_fw(gt), XE_FW_GSC);

Right below here there is a call to xe_gsc_wait_for_proxy_init_done(), 
which won't work if proxy init failed. I think it might be easier to 
just replace both the completion wait above and the proxy_wait below 
with a call to xe_gsc_wait_for_worker_completion(), which should ensure 
that all GSC operations have completed, no matter what they were. This 
would have the negative effect of waiting for in-progress non-init 
operations to complete before allowing a GT reset to go through, but IMO 
that is an acceptable tradeoff considering that we're already in a GT 
reset situation (unless I'm missing some other dependency)

>   
> diff --git a/drivers/gpu/drm/xe/xe_gsc.h b/drivers/gpu/drm/xe/xe_gsc.h
> index ce390bffb163..52eab401f673 100644
> --- a/drivers/gpu/drm/xe/xe_gsc.h
> +++ b/drivers/gpu/drm/xe/xe_gsc.h
> @@ -17,6 +17,7 @@ int xe_gsc_init(struct xe_gsc *gsc);
>   int xe_gsc_init_post_hwconfig(struct xe_gsc *gsc);
>   int xe_gsc_reinit(struct xe_gsc *gsc);
>   void xe_gsc_wait_for_worker_completion(struct xe_gsc *gsc);
> +bool xe_gsc_reload_in_progress(struct xe_gsc *gsc);
>   void xe_gsc_stop_prepare(struct xe_gsc *gsc);
>   void xe_gsc_load_start(struct xe_gsc *gsc);
>   void xe_gsc_hwe_irq_handler(struct xe_hw_engine *hwe, u16 intr_vec);
> diff --git a/drivers/gpu/drm/xe/xe_gsc_types.h b/drivers/gpu/drm/xe/xe_gsc_types.h
> index 5aaa2a75861f..b7fb6cd1c123 100644
> --- a/drivers/gpu/drm/xe/xe_gsc_types.h
> +++ b/drivers/gpu/drm/xe/xe_gsc_types.h
> @@ -6,6 +6,7 @@
>   #ifndef _XE_GSC_TYPES_H_
>   #define _XE_GSC_TYPES_H_
>   
> +#include <linux/completion.h>
>   #include <linux/iosys-map.h>
>   #include <linux/mutex.h>
>   #include <linux/spinlock.h>
> @@ -60,6 +61,15 @@ struct xe_gsc {
>   		bool component_added;
>   		/** @proxy.started: whether the proxy has been started */
>   		bool started;
> +		/** @proxy.init_failed: whether proxy init previously failed (protected by @lock) */
> +		bool init_failed;
> +		/**
> +		 * @proxy.reload_in_progress: whether a proxy-failed post-S3
> +		 * reload is active (protected by @lock)
> +		 */
> +		bool reload_in_progress;

This variable is actually unrelated to proxy functionality, so IMO it 
could be moved outside of the proxy substructure and renamed to 
no_proxy_reload_in_progress. However, see comment below about 
potentially dropping it.

> +		/** @proxy.reload_done: signaled when a proxy-failed post-S3 reload completes */
> +		struct completion reload_done;
>   		/** @proxy.bo: object to store message to and from the GSC */
>   		struct xe_bo *bo;
>   		/** @proxy.to_gsc: map of the memory used to send messages to the GSC */
> diff --git a/drivers/gpu/drm/xe/xe_gt.c b/drivers/gpu/drm/xe/xe_gt.c
> index d52a4a330661..6e8ea8b5a333 100644
> --- a/drivers/gpu/drm/xe/xe_gt.c
> +++ b/drivers/gpu/drm/xe/xe_gt.c
> @@ -1101,7 +1101,8 @@ int xe_gt_sanitize_freq(struct xe_gt *gt)
>   
>   	if ((!xe_uc_fw_is_available(&gt->uc.gsc.fw) ||
>   	     xe_uc_fw_is_loaded(&gt->uc.gsc.fw) ||
> -	     xe_uc_fw_is_in_error_state(&gt->uc.gsc.fw)) &&
> +	     (xe_uc_fw_is_in_error_state(&gt->uc.gsc.fw) &&
> +	      !xe_gsc_reload_in_progress(&gt->uc.gsc))) &&

AFAIU this extra check is needed because we keep the GSC in error state 
when we reload, right? Any reason not to just move the GSC back to 
LOADABLE state when we decide to attempt a reload of the FW on resume? 
We can then move it back to either transferred or error state in 
gsc_upload_and_init, thus unblocking this function. This approach should 
also allow a simplification of the error handling in gsc_work since it 
won't be possible for the GSC to already be in error state.

Daniele

>   	    XE_GT_WA(gt, 22019338487))
>   		ret = xe_guc_pc_restore_stashed_freq(&gt->uc.guc.pc);
>   

--------------LXeDfQrLpRxd087zxW5dmIDy
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body>
    <br>
    <br>
    <div class="moz-cite-prefix">On 12/17/2026 7:56 PM, Ward Vandewege
      wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:20261218035631.6263-1-ward@jhvc.com">
      <pre wrap="" class="moz-quote-pre">On Meteor Lake, media GT1 requires GSC firmware to be loaded in hardware
for MC6 (gt-c6) entry. When GSC proxy initialization fails on boot (e.g.,
missing mei_gsc_proxy, unbound MEI, passthrough, or firmware-disabled
Intel ME), gsc_work() marks &amp;gsc-&gt;fw as XE_UC_FIRMWARE_LOAD_FAIL.

Unlike lighter GT resets or D3hot, ACPI S3 (deep) powers down the media
tile on iGPUs and resets GSC hardware (HECI1 FWSTS1 returns to 0). On
resume, xe_gsc_load_start() currently returns early on
xe_uc_fw_is_in_error_state(&amp;gsc-&gt;fw), leaving media GT1 pinned in gt-c0
(0% gt-c6) and preventing CPU package C-states deeper than PC2.

Track proxy initialization failure separately in gsc-&gt;proxy.init_failed
(protected by gsc-&gt;lock). When gsc-&gt;fw is in error solely due to a
prior proxy failure and HECI1 FWSTS1 reports that the GSC hardware is
back in reset, allow xe_gsc_load_start() to reload GSC firmware while
skipping proxy initialization on subsequent reloads and updating the
stale comment in xe_gsc_load_start().

Keep &amp;gsc-&gt;fw in XE_UC_FIRMWARE_LOAD_FAIL across proxy-failed reloads so
PXP readiness queries continue returning -EIO and concurrent GT resets
cannot overwrite the error state, track in-flight reloads with
gsc-&gt;proxy.reload_in_progress / reload_done so xe_gsc_stop_prepare()
and xe_gt_sanitize_freq() wait or defer appropriately, and clear
gsc-&gt;proxy.init_failed if a subsequent gsc_upload() fails.

Fixes: 2160f6f6e3cf (&quot;drm/xe/gsc: Do not attempt to load the GSC multiple times&quot;)
Closes: <a class="moz-txt-link-freetext" href="https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9965">https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9965</a>
Signed-off-by: Ward Vandewege <a class="moz-txt-link-rfc2396E" href="mailto:ward@jhvc.com">&lt;ward@jhvc.com&gt;</a>
---
v3:
- Keep &amp;gsc-&gt;fw in XE_UC_FIRMWARE_LOAD_FAIL during proxy-failed post-S3
  reloads (returning early from the error-state branch in
  xe_gsc_load_start()) so PXP readiness queries continue returning -EIO
  and concurrent GT resets cannot overwrite LOAD_FAIL (Sashiko).
- Track in-flight proxy-failed reloads with gsc-&gt;proxy.reload_in_progress
  and reload_done under gsc-&gt;lock so xe_gsc_stop_prepare() waits cleanly
  and xe_gt_sanitize_freq() does not lift WA_22019338487 prematurely
  (Sashiko).
- Clear gsc-&gt;proxy.init_failed on gsc_upload() failure (and return -ENODEV
  on -EEXIST when proxy failed), and reset proxy reload state in
  xe_gsc_reinit() (Sashiko).
- Avoid redundant unlocked XE_UC_FIRMWARE_LOAD_FAIL write when gsc-&gt;fw is
  already in error state (Sashiko).

v2:
- Drop xe_gsc_proxy_component_bound() and never re-attempt proxy init
  after a prior proxy init failure (Daniele).
- Drop redundant gsc-&gt;proxy.init_failed = false reset (Daniele).

Tested v3 on drm-tip (01d648a3f72a) on a Meteor Lake-P laptop (8086:7d55,
NovaCustom V56, Dasharo v1.0.1) across two consecutive S3 cycles: GT1
gt-c6 ~100% and CPU PC8 ~69-78% after both resumes, with clean HuC
re-authentication and GSC reload without proxy.

Note: My address is not yet on the CI allowlist, so Patchwork will not
auto-trigger CI; a manual retest from a Patchwork project owner would be
appreciated once v3 looks good.

Note: An AI coding assistant was used to assist with source analysis and
drafting; all drm-tip builds, S3 cycles, and hardware measurements were
run and verified on physical hardware by the author.

 drivers/gpu/drm/xe/xe_gsc.c       | 132 +++++++++++++++++++++++++++---
 drivers/gpu/drm/xe/xe_gsc.h       |   1 +
 drivers/gpu/drm/xe/xe_gsc_types.h |  10 +++
 drivers/gpu/drm/xe/xe_gt.c        |   3 +-
 4 files changed, 132 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gsc.c b/drivers/gpu/drm/xe/xe_gsc.c
index 8edb8cee3cbd..567a7fc94063 100644
--- a/drivers/gpu/drm/xe/xe_gsc.c
+++ b/drivers/gpu/drm/xe/xe_gsc.c
@@ -187,6 +187,14 @@ static int gsc_fw_is_loaded(struct xe_gt *gt)
 			      HECI1_FWSTS1_INIT_COMPLETE;
 }
 
+static bool gsc_fw_is_in_reset(struct xe_gt *gt)
+{
+	u32 fwsts1 = xe_mmio_read32(&amp;gt-&gt;mmio, HECI_FWSTS1(MTL_GSC_HECI1_BASE));
+
+	return REG_FIELD_GET(HECI1_FWSTS1_CURRENT_STATE, fwsts1) ==
+	       HECI1_FWSTS1_CURRENT_STATE_RESET;
+}
+
 static int gsc_fw_wait(struct xe_gt *gt)
 {
 	/*
@@ -265,8 +273,13 @@ static int gsc_upload_and_init(struct xe_gsc *gsc)
 	struct xe_gt *gt = gsc_to_gt(gsc);
 	struct xe_tile *tile = gt_to_tile(gt);
 	unsigned int fw_ref;
+	bool proxy_failed;
 	int ret;
 
+	spin_lock_irq(&amp;gsc-&gt;lock);
+	proxy_failed = gsc-&gt;proxy.init_failed;
+	spin_unlock_irq(&amp;gsc-&gt;lock);</pre>
    </blockquote>
    <br>
    Why do we need locking around gsc-&gt;proxy.init_failed?
    gsc_upload_and_init is called from a work&nbsp;<span style="white-space: normal">queued by xe_gsc_load_start, so those
      can't race. The only other user I see is xe_gsc_reinit, which is
      only running post-flr, and we should already be making sure that
      the worker is not running at that point (xe_device_suspend calls
      gt_suspend prepare which eventually reaches
      xe_gsc_wait_for_worker_completion).<br>
      If there really is a risk of parallel execution that I am not
      seeing, then just reading the value under lock will not work
      because the value might change right after we release the lock.<br>
      <br>
    </span>
    <blockquote type="cite" cite="mid:20261218035631.6263-1-ward@jhvc.com">
      <pre wrap="" class="moz-quote-pre">
+
 	if (tile-&gt;primary_gt &amp;&amp; XE_GT_WA(tile-&gt;primary_gt, 14018094691)) {
 		fw_ref = xe_force_wake_get(gt_to_fw(tile-&gt;primary_gt), XE_FORCEWAKE_ALL);
 
@@ -285,10 +298,20 @@ static int gsc_upload_and_init(struct xe_gsc *gsc)
 	if (tile-&gt;primary_gt &amp;&amp; XE_GT_WA(tile-&gt;primary_gt, 14018094691))
 		xe_force_wake_put(gt_to_fw(tile-&gt;primary_gt), fw_ref);
 
-	if (ret)
+	if (ret) {
+		if (ret == -EEXIST)
+			return proxy_failed ? -ENODEV : -EEXIST;
+
+		if (proxy_failed) {</pre>
    </blockquote>
    <br>
    This could use a comment to explain why we clear the
    proxy.init_failed in this case<br>
    <br>
    <blockquote type="cite" cite="mid:20261218035631.6263-1-ward@jhvc.com">
      <pre wrap="" class="moz-quote-pre">
+			spin_lock_irq(&amp;gsc-&gt;lock);
+			gsc-&gt;proxy.init_failed = false;
+			spin_unlock_irq(&amp;gsc-&gt;lock);
+		}
 		return ret;
+	}
 
-	xe_uc_fw_change_status(&amp;gsc-&gt;fw, XE_UC_FIRMWARE_TRANSFERRED);
+	if (!proxy_failed)
+		xe_uc_fw_change_status(&amp;gsc-&gt;fw, XE_UC_FIRMWARE_TRANSFERRED);
 
 	/* GSC load is done, restore expected GT frequencies */
 	xe_gt_sanitize_freq(gt);
@@ -299,9 +322,19 @@ static int gsc_upload_and_init(struct xe_gsc *gsc)
 	if (xe_huc_is_authenticated(&amp;gt-&gt;uc.huc, XE_HUC_AUTH_VIA_GUC))
 		xe_huc_auth(&amp;gt-&gt;uc.huc, XE_HUC_AUTH_VIA_GSC);
 
+	if (proxy_failed) {
+		xe_gt_info(gt,
+			   &quot;GSC FW reloaded without proxy (previous proxy init failed)\n&quot;);
+		return -ENODEV;
+	}
+
 	ret = xe_gsc_proxy_start(gsc);
-	if (ret)
+	if (ret) {
+		spin_lock_irq(&amp;gsc-&gt;lock);
+		gsc-&gt;proxy.init_failed = true;
+		spin_unlock_irq(&amp;gsc-&gt;lock);
 		return ret;
+	}
 
 	xe_gt_dbg(gt, &quot;GSC proxy init completed\n&quot;);
 
@@ -372,10 +405,27 @@ static void gsc_work(struct work_struct *work)
 
 	if (actions &amp; GSC_ACTION_FW_LOAD) {
 		ret = gsc_upload_and_init(gsc);
-		if (ret &amp;&amp; ret != -EEXIST)
-			xe_uc_fw_change_status(&amp;gsc-&gt;fw, XE_UC_FIRMWARE_LOAD_FAIL);
-		else
+		if (ret &amp;&amp; ret != -EEXIST) {
+			if (!xe_uc_fw_is_in_error_state(&amp;gsc-&gt;fw))
+				xe_uc_fw_change_status(&amp;gsc-&gt;fw, XE_UC_FIRMWARE_LOAD_FAIL);
+		} else {
 			xe_uc_fw_change_status(&amp;gsc-&gt;fw, XE_UC_FIRMWARE_RUNNING);
+		}
+
+		spin_lock_irq(&amp;gsc-&gt;lock);
+		if (gsc-&gt;proxy.reload_in_progress) {
+			gsc-&gt;proxy.reload_in_progress = false;
+			complete_all(&amp;gsc-&gt;proxy.reload_done);
+			spin_unlock_irq(&amp;gsc-&gt;lock);
+
+			/*
+			 * Restore WA_22019338487 freq cap once the post-S3
+			 * reload has finished (whether it succeeded or failed).
+			 */
+			xe_gt_sanitize_freq(gt);
+		} else {
+			spin_unlock_irq(&amp;gsc-&gt;lock);
+		}
 	}
 
 	if (actions &amp; GSC_ACTION_SW_PROXY)
@@ -408,6 +458,7 @@ int xe_gsc_init(struct xe_gsc *gsc)
 	gsc-&gt;fw.type = XE_UC_FW_TYPE_GSC;
 	INIT_WORK(&amp;gsc-&gt;work, gsc_work);
 	spin_lock_init(&amp;gsc-&gt;lock);
+	init_completion(&amp;gsc-&gt;proxy.reload_done);
 
 	/* The GSC uC is only available on the media GT */
 	if (tile-&gt;media_gt &amp;&amp; (gt != tile-&gt;media_gt)) {
@@ -509,6 +560,17 @@ int xe_gsc_init_post_hwconfig(struct xe_gsc *gsc)
 	return err;
 }
 
+bool xe_gsc_reload_in_progress(struct xe_gsc *gsc)
+{
+	bool reloading;
+
+	spin_lock_irq(&amp;gsc-&gt;lock);
+	reloading = gsc-&gt;proxy.reload_in_progress;
+	spin_unlock_irq(&amp;gsc-&gt;lock);</pre>
    </blockquote>
    <br>
    Same issue with locking here, if there is an actual risk of racing
    here then we can't just lock read and unlock as the value might
    change after unlock.<br>
    <br>
    <blockquote type="cite" cite="mid:20261218035631.6263-1-ward@jhvc.com">
      <pre wrap="" class="moz-quote-pre">
+
+	return reloading;
+}
+
 void xe_gsc_load_start(struct xe_gsc *gsc)
 {
 	struct xe_gt *gt = gsc_to_gt(gsc);
@@ -518,15 +580,37 @@ void xe_gsc_load_start(struct xe_gsc *gsc)
 		return;
 
 	/*
-	 * The GSC HW is only reset by driver FLR or D3cold entry. We don't
-	 * support the former at runtime, while the latter is only supported on
-	 * DGFX, for which we don't support GSC. Therefore, if GSC failed to
-	 * load previously there is no need to try again because the HW is
-	 * stuck in the error state.
+	 * On iGPUs, the GSC HW survives GT resets and D3hot, and at runtime is
+	 * only reset by driver FLR or ACPI S3 (D3cold is only supported on DGFX,
+	 * for which we don't support GSC). If GSC failed to load previously,
+	 * only retry when it failed solely at proxy init and the HW is back in
+	 * reset (e.g., after S3 resume) so media GT can re-enter MC6.
 	 */
 	xe_assert(xe, !IS_DGFX(xe));
-	if (xe_uc_fw_is_in_error_state(&amp;gsc-&gt;fw))
+	if (xe_uc_fw_is_in_error_state(&amp;gsc-&gt;fw)) {
+		bool proxy_failed;
+
+		spin_lock_irq(&amp;gsc-&gt;lock);
+		proxy_failed = gsc-&gt;proxy.init_failed &amp;&amp;
+			       !gsc-&gt;proxy.reload_in_progress;</pre>
    </blockquote>
    <br>
    It shouldn't be possible to be here while the worker is still
    running, so reload_in_progress should be guaranteed to be false at
    this point (and below).<br>
    Also, same question about locking for
    gsc-&gt;proxy.reload_in_progress as for gsc-&gt;proxy.init_failed.<br>
    <br>
    <blockquote type="cite" cite="mid:20261218035631.6263-1-ward@jhvc.com">
      <pre wrap="" class="moz-quote-pre">
+		spin_unlock_irq(&amp;gsc-&gt;lock);
+
+		if (!proxy_failed || !gsc_fw_is_in_reset(gt))
+			return;
+
+		spin_lock_irq(&amp;gsc-&gt;lock);
+		if (!gsc-&gt;proxy.init_failed || gsc-&gt;proxy.reload_in_progress) {
+			spin_unlock_irq(&amp;gsc-&gt;lock);
+			return;
+		}
+		gsc-&gt;proxy.reload_in_progress = true;
+		reinit_completion(&amp;gsc-&gt;proxy.reload_done);
+		gsc-&gt;work_actions |= GSC_ACTION_FW_LOAD;
+		spin_unlock_irq(&amp;gsc-&gt;lock);
+
+		queue_work(gsc-&gt;wq, &amp;gsc-&gt;work);
 		return;
+	}
 
 	/* GSC FW survives GT reset and D3Hot */
 	if (gsc_fw_is_loaded(gt)) {
@@ -561,6 +645,12 @@ int xe_gsc_reinit(struct xe_gsc *gsc)
 	if (!xe_uc_fw_is_loadable(&amp;gsc-&gt;fw))
 		return 0;
 
+	spin_lock_irq(&amp;gsc-&gt;lock);
+	gsc-&gt;proxy.init_failed = false;
+	gsc-&gt;proxy.reload_in_progress = false;
+	complete_all(&amp;gsc-&gt;proxy.reload_done);
+	spin_unlock_irq(&amp;gsc-&gt;lock);
+
 	return xe_uc_fw_reinit(&amp;gsc-&gt;fw);
 }
 
@@ -569,8 +659,24 @@ void xe_gsc_stop_prepare(struct xe_gsc *gsc)
 	struct xe_gt *gt = gsc_to_gt(gsc);
 	int ret;
 
-	if (!xe_uc_fw_is_loadable(&amp;gsc-&gt;fw) || xe_uc_fw_is_in_error_state(&amp;gsc-&gt;fw))
+	if (!xe_uc_fw_is_loadable(&amp;gsc-&gt;fw))
+		return;
+
+	if (xe_uc_fw_is_in_error_state(&amp;gsc-&gt;fw)) {
+		if (!xe_gsc_reload_in_progress(gsc))
+			return;
+
+		/*
+		 * Wait for an in-flight proxy-failed post-S3 reload (FW upload
+		 * and HuC auth) before stopping the GT so we neither reset
+		 * mid-load nor stall waiting for proxy init that is skipped.
+		 */
+		if (!wait_for_completion_timeout(&amp;gsc-&gt;proxy.reload_done,
+						 msecs_to_jiffies(1000)))
+			xe_gt_err(gt,
+				  &quot;failed to wait for GSC FW reload before uc stop\n&quot;);
 		return;
+	}
 
 	xe_force_wake_assert_held(gt_to_fw(gt), XE_FW_GSC);</pre>
    </blockquote>
    <br>
    Right below here there is a call to
    xe_gsc_wait_for_proxy_init_done(), which won't work if proxy init
    failed. I think it might be easier to just replace both the
    completion wait above and the proxy_wait below with a call to
    xe_gsc_wait_for_worker_completion(), which should ensure that all
    GSC operations have completed, no matter what they were. This would
    have the negative effect of waiting for in-progress non-init
    operations to complete before allowing a GT reset to go through, but
    IMO that is an acceptable tradeoff considering that we're already in
    a GT reset situation (unless I'm missing some other dependency)<br>
    <br>
    <blockquote type="cite" cite="mid:20261218035631.6263-1-ward@jhvc.com">
      <pre wrap="" class="moz-quote-pre">
 
diff --git a/drivers/gpu/drm/xe/xe_gsc.h b/drivers/gpu/drm/xe/xe_gsc.h
index ce390bffb163..52eab401f673 100644
--- a/drivers/gpu/drm/xe/xe_gsc.h
+++ b/drivers/gpu/drm/xe/xe_gsc.h
@@ -17,6 +17,7 @@ int xe_gsc_init(struct xe_gsc *gsc);
 int xe_gsc_init_post_hwconfig(struct xe_gsc *gsc);
 int xe_gsc_reinit(struct xe_gsc *gsc);
 void xe_gsc_wait_for_worker_completion(struct xe_gsc *gsc);
+bool xe_gsc_reload_in_progress(struct xe_gsc *gsc);
 void xe_gsc_stop_prepare(struct xe_gsc *gsc);
 void xe_gsc_load_start(struct xe_gsc *gsc);
 void xe_gsc_hwe_irq_handler(struct xe_hw_engine *hwe, u16 intr_vec);
diff --git a/drivers/gpu/drm/xe/xe_gsc_types.h b/drivers/gpu/drm/xe/xe_gsc_types.h
index 5aaa2a75861f..b7fb6cd1c123 100644
--- a/drivers/gpu/drm/xe/xe_gsc_types.h
+++ b/drivers/gpu/drm/xe/xe_gsc_types.h
@@ -6,6 +6,7 @@
 #ifndef _XE_GSC_TYPES_H_
 #define _XE_GSC_TYPES_H_
 
+#include &lt;linux/completion.h&gt;
 #include &lt;linux/iosys-map.h&gt;
 #include &lt;linux/mutex.h&gt;
 #include &lt;linux/spinlock.h&gt;
@@ -60,6 +61,15 @@ struct xe_gsc {
 		bool component_added;
 		/** @proxy.started: whether the proxy has been started */
 		bool started;
+		/** @proxy.init_failed: whether proxy init previously failed (protected by @lock) */
+		bool init_failed;
+		/**
+		 * @proxy.reload_in_progress: whether a proxy-failed post-S3
+		 * reload is active (protected by @lock)
+		 */
+		bool reload_in_progress;</pre>
    </blockquote>
    <br>
    This variable is actually unrelated to proxy functionality, so IMO
    it could be moved outside of the proxy substructure and renamed to
    no_proxy_reload_in_progress. However, see comment below about
    potentially dropping it.<br>
    <br>
    <blockquote type="cite" cite="mid:20261218035631.6263-1-ward@jhvc.com">
      <pre wrap="" class="moz-quote-pre">
+		/** @proxy.reload_done: signaled when a proxy-failed post-S3 reload completes */
+		struct completion reload_done;
 		/** @proxy.bo: object to store message to and from the GSC */
 		struct xe_bo *bo;
 		/** @proxy.to_gsc: map of the memory used to send messages to the GSC */
diff --git a/drivers/gpu/drm/xe/xe_gt.c b/drivers/gpu/drm/xe/xe_gt.c
index d52a4a330661..6e8ea8b5a333 100644
--- a/drivers/gpu/drm/xe/xe_gt.c
+++ b/drivers/gpu/drm/xe/xe_gt.c
@@ -1101,7 +1101,8 @@ int xe_gt_sanitize_freq(struct xe_gt *gt)
 
 	if ((!xe_uc_fw_is_available(&amp;gt-&gt;uc.gsc.fw) ||
 	     xe_uc_fw_is_loaded(&amp;gt-&gt;uc.gsc.fw) ||
-	     xe_uc_fw_is_in_error_state(&amp;gt-&gt;uc.gsc.fw)) &amp;&amp;
+	     (xe_uc_fw_is_in_error_state(&amp;gt-&gt;uc.gsc.fw) &amp;&amp;
+	      !xe_gsc_reload_in_progress(&amp;gt-&gt;uc.gsc))) &amp;&amp;</pre>
    </blockquote>
    <br>
    AFAIU this extra check is needed because we keep the GSC in error
    state when we reload, right? Any reason not to just move the GSC
    back to LOADABLE state when we decide to attempt a reload of the FW
    on resume? We can then move it back to either transferred or error
    state in gsc_upload_and_init, thus unblocking this function. This
    approach should also allow a simplification of the error handling in
    gsc_work since it won't be possible for the GSC to already be in
    error state.<br>
    <br>
    Daniele<br>
    <br>
    <blockquote type="cite" cite="mid:20261218035631.6263-1-ward@jhvc.com">
      <pre wrap="" class="moz-quote-pre">
 	    XE_GT_WA(gt, 22019338487))
 		ret = xe_guc_pc_restore_stashed_freq(&amp;gt-&gt;uc.guc.pc);
 
</pre>
    </blockquote>
    <br>
  </body>
</html>

--------------LXeDfQrLpRxd087zxW5dmIDy--

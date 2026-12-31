Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36111606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 06:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HvRVwGKB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BBD0510E2D9;
	Thu, 31 Dec 2026 06:32:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CD77110E07A;
 Thu, 31 Dec 2026 06:32:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798698722; x=1830234722;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=U15zlz6X17JsmLCcMcxkD3+FUbMdM28XgmhQZjeDTZM=;
 b=HvRVwGKBsxZi/HPwGnGZ5sd+0bbb1ni2SMIXLcFlZJVFfQOm8396s+5r
 1QpLSAtm0zefvprEsZhB2ccMlkS1sHUkBxbl3MeHmHW58h4R2XgS02zK1
 BIfqCCoqnBJDWBDl08P2ZqZ7ugNSD0pxWAej1SSfyLZR6SmE7IMbsqh7m
 yJBeR8/NdE8M42+iIcaESG7ST278JBVIQ6UIy7aAuV7k5GEYGADYjVPcM
 DsuLttY1atZ/6o7qru6td74X4bry4NPzeLeA1GOCFzk9o1pkrNrMvit9+
 2gYsbywuiorUgtZ1Zeftmmi2jzbVplEw+nTxeMfCR6hXz4j72iyhFsz22 A==;
X-CSE-ConnectionGUID: 7weGZwmmQ5azXWkRxsKqRg==
X-CSE-MsgGUID: iw4c2DOfSyK04zfHrfPFhg==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7611116"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7611116"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 22:32:01 -0800
X-CSE-ConnectionGUID: MvEGiEPRReyLn4q7a9UwIA==
X-CSE-MsgGUID: w5zCcjnRTX+eeEzjHPX8GQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="20753069"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 22:32:01 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 22:32:00 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 22:32:00 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.26) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 22:32:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=epBtgeThzYAZLLEXyGmM1fXvDhApCRa0VdKXx367U2wt5bq3TxfTDMbjX65ozjdUtZBDu7DCvgEOWD6F2Ph7GuKClo9CzYWTubSfFXWndkHSt+RxkyqVP731FenbcAw/OUYsZ+fZU3uYlUIn/2+lKhY1h2oyxeJDuk/SM0CBif7lfL5sgTtKEC22yL2+0k2ekQzhYnm3KArP/NXzszVIu7toh56lNoQjBxFV5uJfZhmNm9SDgtSjWDTjfYyRRwe58IEacGyAFZuggrL4BYyzZMIRXxPPidvlHokl4zBE6ZixO1eFSXSNCYkU1xmo3fuW9HpEOD+SQEpmQMXPD2w7Yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U15zlz6X17JsmLCcMcxkD3+FUbMdM28XgmhQZjeDTZM=;
 b=tsxDaC9BpFOLDzmgSwPTQ3hBFt5jQen9JE/YImJrEeLGDBOlDkjymLDL5G0YWQcgXht0xdm7SEljxGyZrRt5d1FV8ypVkDDEvdlH8XVilTtOC34u7ktIYy6T/23HFC8Jz8nSDqOCHlYlkM5gtStQ20tcd2mjzAcB5sVNb1K42tRsn2NrEQapMd/rZf7VMQLvCdLLjcMmpCdXMcKAfR8djg86jEZadNRTWdTRVoVrMh0Fc37OH8U8fmnR2+ynGJpmXg7Rf2mzjo5UgyO2sfZJeTdp0qOtpBYWI2SPjWYBp330biM/B18wjgfLl9mW2uTkv4VDZhbH53ZP+5FQDb1/ag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY5PR11MB6440.namprd11.prod.outlook.com (2603:10b6:930:33::9)
 by PH7PR11MB5887.namprd11.prod.outlook.com (2603:10b6:510:136::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 06:31:54 +0000
Received: from CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757]) by CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757%6]) with mapi id 15.21.0779.004; Thu, 31 Dec 2026
 06:31:54 +0000
Message-ID: <ccbd6aa2-2966-4387-a87a-67be87e7e699@intel.com>
Date: Thu, 31 Dec 2026 12:01:43 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 07/19] drm/i915/dp: Account for the symbol TG in the
 SST BW calculations
To: Arun R Murthy <arun.r.murthy@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>
CC: Jani Nikula <jani.nikula@linux.intel.com>,
 <chaitanya.kumar.borah@intel.com>, <uma.shankar@intel.com>,
 <suraj.kandpal@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v11-0-e306d093b529@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v11-7-e306d093b529@intel.com>
Content-Language: en-US
From: Dibin Moolakadan Subrahmanian <dibin.moolakadan.subrahmanian@intel.com>
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v11-7-e306d093b529@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0115.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d0::15) To CY5PR11MB6440.namprd11.prod.outlook.com
 (2603:10b6:930:33::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PR11MB6440:EE_|PH7PR11MB5887:EE_
X-MS-Office365-Filtering-Correlation-Id: 97a7ee0a-40a6-4553-9c6c-08df6707c309
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|1800799024|23010399003|366016|5023799004|11063799006|56012099006|4143699003|261009223027099003|3023799007|18002099003|22082099003|261022105027099003|261022075727099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: pu/QjWY0TI+AOscYj/jyWlHzae4BXraXdPgd0/scGVfKLhOPoDqEiUF0bUWClRwCPNDGaaCghOhjrSNqKsRj7mazrZhixNsxaegakQZ32qfJm3JHYYYRjSvuw9yRt169OZ8ZkUnGUIy6avi735hOHv0ZDvE7shUc0MRkkf0kQynj81d6nRlSAUqES3aCZDNXl98MYi5xpIrQVIVcU9CabrPP0A/lQDsvcXIUm3WiBcKNXf3kDE4iekQgAXQxc2ILySvY9GBGALzz08tvP4Y1DcwktFUlehCB1zRkDHAm/anRlaUW9Wxik6gdIKcsKSztDt23girgKjfXeMhnnytBfuYpJPv6koOtI4s0mxYyg4J28rPlXQgpMjK4XvFfqFGUpN2YD8lOhNL+Z73YyzZYQdNTxoOTdnVFGzy+8qjlKH3n6e0HnXFzMgZ5Yy1PXZa/qL9KwWQAOsNC8QyWsnf4719Z34/pwowZNYUtb5H6+ZQ98lbuCkEfgXU+pzQfzElT+vHGFRZF5/MMzGgV52c34QwAvWMxRVviaUwbO8nQQtScM5mzXultQ/7guMddVEKJHYxRs6dw62JXVTz08DzLZsvnAT3ogAFRiY1JUX3AdlqyDb4EUZ0SP23rWm2N6dNs3PVlCB0jW54DeeHQHZosIrWoqCe5t81ixPJybaseMhM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY5PR11MB6440.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(1800799024)(23010399003)(366016)(5023799004)(11063799006)(56012099006)(4143699003)(261009223027099003)(3023799007)(18002099003)(22082099003)(261022105027099003)(261022075727099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NWNEWm1lWjJUSjU3Tmg0aHJJeDk1U3YxSXJSRjRhTFFxaWt0TldVK2Fvby9w?=
 =?utf-8?B?eXJTdGdEWWhvWldUcGlpQi9IWElOeUJnVXp6aSt2aTAyeWFiVDg0U2VzT2Zp?=
 =?utf-8?B?WXdMSGNZNk9aNzhodDFabEpxeDNZREJYM29WZS9jOU44SkJzQWZ1bml2WXpJ?=
 =?utf-8?B?SmhMV1VDMHRvRWFFeHFvYjV4L29Sa2dMemNJNElpbDZtNDJ3YXNTbFFhVzFk?=
 =?utf-8?B?ZjRROS9ZaWViai9hbi9uajNrRWFlZWV0UUxFemtxWnUyL2JFbkhMbEFHaDJZ?=
 =?utf-8?B?TGNHUGc0K2t1Rm04ZnVPcVl3NDI3d2pvSHJIcXF5QjlCT1dEUTIvUlZkNFlk?=
 =?utf-8?B?TGprUHV0UUx1dXc4bVQ1a2dpb05vTlNUSnBLOWhXWU1KWDRuMS9uMlI2aFlU?=
 =?utf-8?B?bjJqaktrN0QxTzFleHorYUROSjdwYkJTWWc5VnJ0WWROZmI1RnhGMVV0b3Rp?=
 =?utf-8?B?MEZGNi9EU0l3QWJITSszWk9ncTdIT0lrTFhBenRua3dUcmorTUlnV09sRm5C?=
 =?utf-8?B?bmwvNjM0L2QrSDNPLzdoVGQ3YmF4Y0J3QjJ0eGUwSFd5Z2xrdG1TYVQ5d0Rm?=
 =?utf-8?B?V1IvQlg2RzJjNE1tQk1zSTViQWc0NnRiczdna2haR25PQ2I0SVFpOG5EcWIy?=
 =?utf-8?B?UzR3ZW9YWGtlMWp1Y0J5b1Vmc1VNNGZxRXpxVnhwWjlNZTJUQ1BDWWxFOWZM?=
 =?utf-8?B?Zm9XMy9uQ3RqYlZrLzdVK2prcXpzS1Rpdk1MRU1DMElYNkdsZXl0T1dXam16?=
 =?utf-8?B?UzdaQ2lyM0F5QnpzbU1PeXd3dmFaQmVVWWJCWWVrWUpwSG0vY0dVdXgza0RV?=
 =?utf-8?B?QmdlMWJ5QkZTNmlmd0VvY0tSWHRhMExKcE9xWEZlbzZRVFBuMlI2TFBMWjhk?=
 =?utf-8?B?dENXbitKTTJQWHBwOGllUEZFc1N1QUtLNE1ENlNqZnNIeVJPTCtDVE1UbkJn?=
 =?utf-8?B?MTV0RFY1Q0lVbHVubXlxbXU0a1hvMGdRWXhkb2F4ZklQejVLZklXTGZEbW5F?=
 =?utf-8?B?MU5oaTVOTVBIRnM0ZnliMjc3NzYvbFRReTV4cERxbzRrR2NLVDFyQTFZS3J1?=
 =?utf-8?B?SHByYjljUkpFRmliQ0kybnNCUHQ5UGdBREl0RGszU3BQT2xuN0RweVBmcWEx?=
 =?utf-8?B?b1ZKWUNTWjkvOUYvMW4xelZmMUJjQ1YzNXAyZ1FUdXU3STNlNTliR0FLMGtW?=
 =?utf-8?B?ZU9pRUZDQ2FjL3F0Z0h5NGpycVprUnRkd0wyRUFWNGR6MjhNZFBxcGdjV09E?=
 =?utf-8?B?dG5hbk15eTBIQnBRSGVyNHJDNkRYU1pRYUtWdy85NFhhSVdPeVAvb2E0T3Jt?=
 =?utf-8?B?eVlsSEhNUVNpQ3hmeTRHQk1KRUwzOWlDSWtnbVp6T0d3TFZxdVV5Y2FqRCsy?=
 =?utf-8?B?eDlyOEp3N2ZZWk12SUYxb053ZzQ2YWZzUCsyS3lCTG5EYzQ3QzhpQWxhMmxS?=
 =?utf-8?B?NXRzbXJDUXZCSjBCRzhNMjY4OEZudjE4eEE4Y3A1clNjYllYQzYvcXhxbXkw?=
 =?utf-8?B?aEI0UzFCeVNFdjF3bitrdDYyMmYwczFIZ1pmK0NEKzk3NWRNRVl4eU5tMkdL?=
 =?utf-8?B?U3BodEl6UEhtWVp1T0h0S3RiUVJhLzlWYTI2dG11Y0V3djJlUnJIT0JuR1BM?=
 =?utf-8?B?eEwwbW9jNWd2VjdxTkFDM2VPNGxaeEUzRmdlQkM2SW1uTVh2dWVsbzR3Wmhm?=
 =?utf-8?B?R0V2MEZiSERGbHVubWJqT2FST2l1aUhQS1FtOHN5VEVvU2FNMTlXdzc1bmxR?=
 =?utf-8?B?VTRKSldUa2RYRHJBdFJLZDJ0ckJZcWlRRmNSck1WQ1pHZ1VHYWo2alJyZ0VR?=
 =?utf-8?B?b3dWdkFSU2x2L0R3My9qbW1DSldRUHozRFBpbFh5NG10aW5WVXk2NmpSVWk3?=
 =?utf-8?B?c0QrNUM2QXZWelNqVHhiMFZMeXdBMGloVmJrMklSdHI0UGJ1OFNuWTd2OTkr?=
 =?utf-8?B?cDB4VDZLVFlzYnhBbTZCb1pVQnN0eHJ6YnpjdVpJNFVqbFZRRVI1NzhPNmdV?=
 =?utf-8?B?eUs1VEN0Wk50MWtUazNLOFVhVG54Q0tTYWhocC9hWHZZZWdvTVVZRWxXb0gz?=
 =?utf-8?B?L2RQTTVCZmUrWEVGcTc5S2JmWERCWlhtb042ZXJQU1JoVGh0eU1LRmJVVDRm?=
 =?utf-8?B?aERjUFVTcHdxek9oSnJjc3hDQjNHaS91MEdPdjk5TkhRekVHZE1ZTVgwSVZm?=
 =?utf-8?B?VEkxeVBjNE53MWFUM09UTlh6QXkwSWsxWUlxeWVKM1ZYZWo0UFdOODJPdjRz?=
 =?utf-8?B?dVhlRVhDMXNLQXQxUjFoS1QvQUpLQUVYY1NVbjZPRkpoWTdGNVR6SndmcThN?=
 =?utf-8?B?MndiSEhlSjlWekJUcEV2K3M4azJoYjNnZTExS2E4bGw4Zkw0dzhXSGRybnZt?=
 =?utf-8?Q?jE7/3rZy8KdHvMa60m9FyzAcIHIn99KGF8SoQgPyjSuYD?=
X-MS-Exchange-AntiSpam-MessageData-1: JZU6bBzs3kkdzw==
X-Exchange-RoutingPolicyChecked: PSDRFE3XNLHmHQdVcEwcWc7FctbXEif3IPPji3t/7YqdxvKU077ckqES5bWFAEgnyG5dhGn5w82HlSddRh/i56oYlQdJQHnjPVxk0OukntmRmeyJrjddAZT78hbI7IVMRN6LWeMbwF4/pxOh/FsdVfAfZ+6hZIzAI9dZ70/rIUxysyK6m3UO/S8UiaNaz7Qmv8B8gG1XgPtJPjnOyPfHu5bCusQmToSiAhsviJnLgRTzKecG9mX39vzm3u1fHUW3QrjPz1EZ7+/m3H/KylNaFL/2kgxxP4XSacLvW7cYsm9/D36Fu7NcBOl7IihNezKFYMrMVLMb27LDeF9v/MS8AA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 97a7ee0a-40a6-4553-9c6c-08df6707c309
X-MS-Exchange-CrossTenant-AuthSource: CY5PR11MB6440.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 06:31:54.5615 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1GiBMazjTwKOfBlJqe8tQMVwhrmLg0EyMx0O9q4aKbnpeM+mEQMzpc6P5fPh7vNDAvz6+DpK8EYucq8qgV+uAMU0hYtZZxsZIVIseQhAyxFCFhLyXgWH8E5i9oIahXxn
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB5887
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/2026 9:07 PM, Arun R Murthy wrote:
> With the symbol based timing generator the stream is padded per line with
> the LL symbol cycle granularity, which the pixel based timing generator
> based BW model doesn't account for. As the link config and the TU are
> sized from that model, nothing guaranteed that the Data M/N of the symbol
> based timing generator fits the link.
>
> Compute the LL symbol cycle counts of a stream, and from them the
> effective bpp (EFF_PIX_BPP_LL_SYM), and use that with the SSC and FEC
> margin of drm_dp_bw_margin_overhead() for the BW of the stream. A stream
> whose LL symbol timings don't fit the timing generator registers has no
> valid BW, so it is pruned already in the mode validation and the link
> config search, there is no fallback to the pixel based timing generator.
> The remaining SST paths and MST follow in separate patches.
>
> The SSC margin is reserved whenever SSC may be used, as the Data M/N has
> to fit with the spread of the PLL too.
>
> The timing generator is not used yet, intel_dp_use_symbol_tg() still
> returns false.
>
> v8: Reserve the SSC BW margin also for SST when SSC may be used, as the
>      Data M/N has to fit with the SSC spread too (Sashiko, Chaitanya)
>      Do the effective data rate multiplication in 64 bit, as the effective
>      bpp of a tiny Htotal mode can be large (Sashiko)
>      Reject streams whose effective bpp doesn't fit the u16 of the Link M/N
>      computation (Sashiko)
>      Split from the MST BW calculation, the remaining SST paths and the
>      pruning patches (Chaitanya)
> v9: Drop the unused struct drm_display_mode forward declaration from
>      intel_dp.h (Sashiko)
>
> Bspec: 68922
> Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
> ---
>   drivers/gpu/drm/i915/display/intel_dp.c | 161 ++++++++++++++++++++++++++++++--
>   drivers/gpu/drm/i915/display/intel_dp.h |   8 ++
>   2 files changed, 159 insertions(+), 10 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
> index 9b3e35777f9b93a8759deaa5ef018c7d26da509b..e58763224d08248acb9fe965c05a6d208b8d176b 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -439,7 +439,7 @@ int intel_dp_link_required(int link_clock, int lane_count,
>   int intel_dp_effective_data_rate(int pixel_clock, int bpp_x16,
>   				 int bw_overhead)
>   {
> -	return DIV_ROUND_UP_ULL(mul_u32_u32(pixel_clock * bpp_x16, bw_overhead),
> +	return DIV_ROUND_UP_ULL(mul_u32_u32(pixel_clock, bpp_x16) * bw_overhead,
>   				1000000 * 16 * 8);
>   }
>   
> @@ -1302,6 +1302,17 @@ bool intel_dp_has_dsc(const struct intel_connector *connector)
>   	return true;
>   }
>   
> +/*
> + * The symbol based timing generator is to be used for 8b/10b MST and 128b/132b
> + * SST/MST, but only once all the pieces needed for that are in place, which is
> + * done by a later patch.
> + */
> +bool intel_dp_use_symbol_tg(const struct intel_connector *connector,
> +			    bool is_mst, bool is_uhbr)
> +{
> +	return false;
> +}
> +
>   static int
>   intel_dp_get_max_m_n_ratio(struct intel_display *display)
>   {
> @@ -1547,7 +1558,7 @@ intel_dp_mode_valid_format(struct intel_connector *connector,
>   			continue;
>   		}
>   
> -		if (mode_rate > max_rate && !dsc) {
> +		if ((mode_rate < 0 || mode_rate > max_rate) && !dsc) {
>   			status = MODE_CLOCK_HIGH;
>   			continue;
>   		}
> @@ -1894,7 +1905,7 @@ intel_dp_compute_link_config_wide(struct intel_dp *intel_dp,
>   								 link_config.rate,
>   								 link_config.lane_count);
>   
> -			if (mode_rate <= link_avail) {
> +			if (mode_rate >= 0 && mode_rate <= link_avail) {
>   				pipe_config->lane_count = link_config.lane_count;
>   				pipe_config->pipe_bpp = bpp;
>   				pipe_config->port_clock = link_config.rate;
> @@ -2101,7 +2112,7 @@ static bool is_bw_sufficient_for_dsc_config(struct intel_connector *connector, b
>   						    output_format, link_bpp_x16,
>   						    bw_overhead_flags);
>   
> -	return available_bw >= required_bw;
> +	return required_bw >= 0 && available_bw >= required_bw;
>   }
>   
>   static int dsc_compute_link_config(struct intel_atomic_state *state,
> @@ -3704,6 +3715,15 @@ intel_dp_queue_modeset_retry_for_link(struct intel_atomic_state *state,
>   	}
>   }
>   
> +/* Whether the link may use SSC, i.e. the Data M/N must fit with the SSC spread too */
> +static bool intel_dp_symbol_tg_ssc_allowed(struct intel_dp *intel_dp)
> +{
> +	struct intel_display *display = to_intel_display(intel_dp);
> +
> +	return intel_panel_use_ssc(display) &&
> +	       intel_dp->dpcd[DP_MAX_DOWNSPREAD] & DP_MAX_DOWNSPREAD_0_5;
> +}
> +

This is a copy of the SSC rule in intel_lt_phy_pll_is_ssc_enabled(),
but without its pipelock exception (SST with a pipelock capable
connector doesn't use SSC), added recently by commit 82eecee7cce4
("drm/i915/pipelock: Keep SSC and CMRR off on pipelock tiles"). Today
the copy only reserves a margin the PLL may not need, but it shows how
the two copies can drift: if the PLL rule changes the other way, the
SSC Data M/N may not fit the link anymore. Could we have one helper
used by both?


>   static void intel_dp_compute_dsc_slices_and_link_bpp(const struct intel_crtc_state *crtc_state,
>   						     int *dsc_slices, int *link_bpp_x16)
>   {
> @@ -3786,10 +3806,117 @@ void intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state)
>   	crtc_state->min_hblank = min_hblank;
>   }
>   
> +/* Number of symbols the transcoder link layer processes in a symbol cycle */
> +#define LL_SYMBOLS_PER_CYCLE	4
> +
> +struct intel_dp_symbol_tg_cycles {
> +	int hactive;
> +	int hblank;
> +	int chunk;
> +};
> +
> +/* dsc_slices is 0 for an uncompressed stream */
> +static void intel_dp_symbol_tg_calc_cycles(int hdisplay, int htotal,
> +					   int link_bpp_x16, int dsc_slices,
> +					   enum intel_output_format output_format,
> +					   bool is_uhbr,
> +					   struct intel_dp_symbol_tg_cycles *cycles)
> +{
> +	int symbol_size = is_uhbr ? 32 : 8;
> +	int hblank_pixels;
> +
> +	cycles->chunk = 0;
> +
> +	if (dsc_slices) {
> +		int slice_width = DIV_ROUND_UP(hdisplay, dsc_slices);
> +		int chunk_bytes = DIV_ROUND_UP(slice_width * link_bpp_x16, 16 * 8);
> +
> +		cycles->chunk = DIV_ROUND_UP(chunk_bytes * 8,
> +					     LL_SYMBOLS_PER_CYCLE * symbol_size);
> +		cycles->hactive = dsc_slices * (cycles->chunk + 1);
> +	} else {
> +		int hact_width = hdisplay;
> +		int pix_bpp_x16 = link_bpp_x16;
> +
> +		/* YUV 4:2:0 without DSC: half the Hactive at twice the bpp */
> +		if (output_format == INTEL_OUTPUT_FORMAT_YCBCR420) {
> +			hact_width /= 2;
> +			pix_bpp_x16 *= 2;
> +		}
> +
> +		cycles->hactive = DIV_ROUND_UP(DIV_ROUND_UP(hact_width, LL_SYMBOLS_PER_CYCLE) *
> +					       pix_bpp_x16, 16 * symbol_size);
> +	}
> +
> +	hblank_pixels = htotal - hdisplay;
> +	cycles->hblank = DIV_ROUND_UP(DIV_ROUND_UP(hblank_pixels, LL_SYMBOLS_PER_CYCLE) *
> +				      link_bpp_x16, 16 * symbol_size);
> +
> +	/* DP 2.1: the minimum Hblank is 5 LL symbol cycles for 8b/10b, 3 for 128b/132b */
> +	cycles->hblank = max(cycles->hblank, is_uhbr ? 3 : 5);

The fixed 5/3 is the DP minimum. Bspec 68922 also lets the sink ask for more: EFF_HBLANK_LL_SYM_CYC_CNT
is the max of the computed value and Rx_Min_HBLANK_LL_SYM_CYC_CNT,
which is DPCD 0221Ah[3:0] + 5 for 8b/10b and DPCD 0221Bh[3:0] + 3 for 128b/132b, if bit 4 of that DPCD
register is set. v7 read these registers; v8 dropped them.
Is it fine to ignore a sink that asks for a larger minimum Hblank?

> +}
> +
> +static bool intel_dp_symbol_tg_cycles_in_range(const struct intel_dp_symbol_tg_cycles *cycles)
> +{
> +	return cycles->hactive + cycles->hblank <= TRANS_LLSYM_HTOTAL_MASK + 1 &&
> +		cycles->chunk <= TRANS_LLSYM_CHUNK_SIZE_MASK;
> +}
> +
> +/*
> + * Get the bpp and the BW overhead to use for the BW calculations of a stream
> + * using the symbol based timing generator. The symbol based timing generator
> + * pads the stream per line with the LL symbol cycle (4 symbols) granularity,
> + * which is accounted for by the effective bpp (EFF_PIX_BPP_LL_SYM), so only the
> + * SSC and FEC margin applies on top of it.
> + *
> + * Returns -EINVAL if the stream's LL symbol timings don't fit the symbol based
> + * timing generator.
> + */
> +int intel_dp_symbol_tg_bw_params(struct intel_dp *intel_dp,
> +				 int hdisplay, int htotal,
> +				 int link_bpp_x16, int dsc_slice_count,
> +				 enum intel_output_format output_format,
> +				 bool is_uhbr, unsigned long bw_overhead_flags,
> +				 int *bw_bpp_x16, int *bw_overhead)
> +{
> +	struct intel_dp_symbol_tg_cycles cycles;
> +	int symbol_size = is_uhbr ? 32 : 8;
> +
> +	intel_dp_symbol_tg_calc_cycles(hdisplay, htotal, link_bpp_x16,
> +				       dsc_slice_count, output_format, is_uhbr,
> +				       &cycles);
> +
> +	if (!intel_dp_symbol_tg_cycles_in_range(&cycles))
> +		return -EINVAL;
> +
> +	if (is_uhbr)
> +		bw_overhead_flags |= DRM_DP_BW_OVERHEAD_UHBR;
> +
> +	/*
> +	 * The Data M/N must fit with the SSC spread as well, see
> +	 * intel_dp_compute_symbol_tg(), so reserve the SSC margin also for SST.
> +	 */
> +	if (intel_dp_symbol_tg_ssc_allowed(intel_dp))
> +		bw_overhead_flags |= DRM_DP_BW_OVERHEAD_SSC_REF_CLK;
> +
> +	/* EFF_PIX_BPP_LL_SYM = EFF_HTOTAL_LL_SYM_CYC_CNT * SYMBOL_SIZE * 4 / Htotal */
> +	*bw_bpp_x16 = DIV_ROUND_UP((cycles.hactive + cycles.hblank) *
> +				   LL_SYMBOLS_PER_CYCLE * symbol_size * 16, htotal);
> +
> +	/* The effective bpp is passed on to the Link M/N computation as a u16 */
> +	if (*bw_bpp_x16 > U16_MAX)
> +		return -EINVAL;
> +
> +	*bw_overhead = max(drm_dp_bw_margin_overhead(bw_overhead_flags),
> +			   intel_dp_bw_fec_overhead(bw_overhead_flags & DRM_DP_BW_OVERHEAD_FEC));

drm_dp_bw_margin_overhead() already adds the FEC overhead, so intel_dp_bw_fec_overhead()
only adds the ~0.45% DSC part of its fixed 2.853% factor, and only with FEC and without SSC.
The effective bpp already includes the DSC chunk padding and the extra cycle per slice,
so do we still need the max() here, or is drm_dp_bw_margin_overhead()
enough?


> +
> +	return 0;
> +}
> +
>   /*
> - * The required data bandwidth of a stream. The timings, the output format and
> - * the DSC slice count are needed for taking the symbol based timing generator
> - * into account.
> + * The required data bandwidth of a stream, taking into account the symbol
> + * based timing generator, if that is used. Returns -EINVAL if the stream
> + * doesn't fit the symbol based timing generator.
>    */
>   int intel_dp_stream_link_required(struct intel_connector *connector, bool is_mst,
>   				  int link_clock, int lane_count,
> @@ -3798,9 +3925,23 @@ int intel_dp_stream_link_required(struct intel_connector *connector, bool is_mst
>   				  enum intel_output_format output_format,
>   				  int link_bpp_x16, unsigned long bw_overhead_flags)
>   {
> -	return intel_dp_link_required(link_clock, lane_count,
> -				      mode_clock, mode_hdisplay,
> -				      link_bpp_x16, bw_overhead_flags);
> +	struct intel_dp *intel_dp = intel_attached_dp(connector);
> +	bool is_uhbr = drm_dp_is_uhbr_rate(link_clock);
> +	int bw_bpp_x16, bw_overhead, ret;
> +
> +	if (!intel_dp_use_symbol_tg(connector, is_mst, is_uhbr))
> +		return intel_dp_link_required(link_clock, lane_count,
> +					      mode_clock, mode_hdisplay,
> +					      link_bpp_x16, bw_overhead_flags);
> +
> +	ret = intel_dp_symbol_tg_bw_params(intel_dp, mode_hdisplay, mode_htotal,
> +					   link_bpp_x16, dsc_slice_count,
> +					   output_format, is_uhbr, bw_overhead_flags,
> +					   &bw_bpp_x16, &bw_overhead);
> +	if (ret)
> +		return ret;

intel_dp_stream_link_required() can now return -EINVAL, but
intel_dp_can_link_train_fallback_for_edp() still only checks
mode_rate > max_rate, so a negative rate passes that check. Patch 8
fixes this before the symbol TG is enabled, so there's no regression in
the series, but can we move that hunk here, with the new error return
and the other caller updates?

> +
> +	return intel_dp_effective_data_rate(mode_clock, bw_bpp_x16, bw_overhead);
>   }
>   
>   int
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.h b/drivers/gpu/drm/i915/display/intel_dp.h
> index b244134ec4e401faf533ee3b07fafff495a44ed5..bd508393886906567e9605e87007aff0941635cf 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.h
> +++ b/drivers/gpu/drm/i915/display/intel_dp.h
> @@ -218,6 +218,14 @@ int intel_dp_dsc_max_src_input_bpc(struct intel_display *display);
>   int intel_dp_dsc_min_src_input_bpc(void);
>   int intel_dp_dsc_min_src_compressed_bpp(void);
>   void intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state);
> +bool intel_dp_use_symbol_tg(const struct intel_connector *connector,
> +			    bool is_mst, bool is_uhbr);
> +int intel_dp_symbol_tg_bw_params(struct intel_dp *intel_dp,
> +				 int hdisplay, int htotal,
> +				 int link_bpp_x16, int dsc_slice_count,
> +				 enum intel_output_format output_format,
> +				 bool is_uhbr, unsigned long bw_overhead_flags,
> +				 int *bw_bpp_x16, int *bw_overhead);
>   int intel_dp_stream_link_required(struct intel_connector *connector, bool is_mst,
>   				  int link_clock, int lane_count,
>   				  int mode_clock, int mode_hdisplay, int mode_htotal,
>


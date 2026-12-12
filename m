Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71212606A31D
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 00:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cwutyjL7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E020E10EF88;
	Sat, 12 Dec 2026 00:39:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7BBCA10E469;
 Sat, 12 Dec 2026 00:39:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797035944; x=1828571944;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=QAxlRjDbwC0jOTJf1oJNUhleF/Sv3wZY5sJ/sVk43Q8=;
 b=cwutyjL7LXpd0VTlWCBVb2RZPo8SgDKBoHkmeos8KXVbQlM1XOiRWNox
 al5agvCDECVeBfGQCI5MFTqZ6pxs1a/4/K2ihohnZftaZbJS2H626J8M0
 8qex9z/2RKCXIIn8d3ISjXd09cJ/3mxOc3eNsEP7r+TPJiBKRhOapLXZu
 X/wrwCcUfdQY+4zWkGlHxMWr8qJ9dPq5t5r0QvLrJyVrvaB2Cysx24HZC
 1j9N4EsT4qqhFITt3ikz5r8x9mPa+bdDbUDtjdy5fdmOClbCQcD0oVgGZ
 wUrtrIt+q4W2nEQNPCnNi/amwen7p9xYw0P8zlRqyc+4mqDly9+5FmFRZ g==;
X-CSE-ConnectionGUID: 4nT+sojzRn2raj7U2VZceg==
X-CSE-MsgGUID: RkcLdHfIQ8WQwuqyouL3hw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6084051"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6084051"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 16:39:04 -0800
X-CSE-ConnectionGUID: OWN63/uBTkaiLGWbyg8XZw==
X-CSE-MsgGUID: qZVHzA9wSBq+i+7AX1KYkQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="17717472"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 16:39:03 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 16:39:03 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 16:39:03 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.16) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 16:39:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XME/SLBidsAROcZDq1ZYimc9MgzpZCiD4CkFi4LY7Rddpm9GCbv+sUfYqrfvzf33jpJkV0xyP2UpqlpJ7ER5TIRoagbqW6Icf5fxeYdy1xEjMz8cg80SNfHAoYL62zrA66KTKlqP9rHW2LhMNiVa5i8b9iY0yWvzQ/T5JfDlOJuhO/AWYTUqUZOOzJyg2h2KBCWT1wLzzec9X6y3RpcQrZiUvhdnHs2wFSxyzupyvmMxr71WQ37vtWk/wQX5l5/5Q9KZ0e4TiIpLLFP7+gjNL6eQaq+kO6f5KdNJrgVU3jO3WIUUdy4hR65MqSsSItT1VYWKBgCeCdHLxb0rAoq7iA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QAxlRjDbwC0jOTJf1oJNUhleF/Sv3wZY5sJ/sVk43Q8=;
 b=wQppSSfj3rFuU5Cy4BDrGySya4jKETCyDbbYmX8aHQVLHU7b7wZYFvG/DJM5sdHBxIa2bce6mWvFtR900qHnTNHpDAqi+PnlSAXACssFvgDKJzheag7KCpG/8WCDsjELKL83FTaNe5jVpE6//zbZb2kjvsCt+MCe2b1ZDxYEqYzjd/UU7Ip4g2EmycR1WVihZ6UqSySU4LcJoqB3Uf4ukmlzaW4S5yASny3WTbqXkKrAhb0gAsqKpeka0GnvMtPEYx/2hy8CArk1sMJ+CtNYubW0XCdabnKFmr4hplHAiLX/rGrLZe1Mu251NE6UGqRycCEcs+7Vailq2xca3uYvQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by BL3PR11MB6388.namprd11.prod.outlook.com (2603:10b6:208:3b8::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sat, 12 Dec
 2026 00:39:00 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Sat, 12 Dec 2026
 00:39:00 +0000
Date: Fri, 11 Dec 2026 16:38:58 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Danilo Krummrich <dakr@kernel.org>
CC: Sanjay Yadav <sanjay.kumar.yadav@intel.com>,
 <dri-devel@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>, Thomas
 =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>, Alice Ryhl
 <aliceryhl@google.com>
Subject: Re: [PATCH v4 1/3] drm/gpuvm: Allow deferring the final free to a
 driver workqueue
Message-ID: <axyXogSLSfH2StTQ@gsse-cloud1.jf.intel.com>
References: <cover.1797012992.git.sanjay.kumar.yadav@intel.com>
 <7979d6ed47577ae278e6ad965ed15d0e575dcca6.1797012992.git.sanjay.kumar.yadav@intel.com>
 <DNIBQ7DQ8FPN.5NB0VFMM4NPQ@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <DNIBQ7DQ8FPN.5NB0VFMM4NPQ@kernel.org>
X-ClientProxiedBy: MW4PR04CA0343.namprd04.prod.outlook.com
 (2603:10b6:303:8a::18) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|BL3PR11MB6388:EE_
X-MS-Office365-Filtering-Correlation-Id: ade6e115-ea89-4062-3f76-08df57e8503f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|10067099003|261028144727099003|56012099006|261021123027099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: J6OzpBP4+quF9jvKn1fJ99MMKFu2oSzeswxJyAqjobeAG/lqQ/Sbrcx6lzTzaSCnwAZQz3KS8awPLpidACQ9e4dGtsuOp3mZuSNWjZ5ciebYuS5zodRPVcUEyTYJhtbEbV9tDJCoTPjh2SxAg1n4iJp4sj/5FQNjqZLjd7xLELknj5k6VfFOdGigRyfVId5Q0Nf0J1aKl7kjnzhC0Ah2ftk8xeyRS9I2iZLvXCx6BLYbST0HXlTi+kd2eLF+H70LC6R9uPq2C16VyovJHZtW1Ic5nyvz7PP1hAdmIVPW+wWwM4b+wbgQOCZ3RZdagMml26qpFRrG1H9wmdRl977AGI+98eebq6l0wz0inUNPl+uDajXUBjOl3W5t8XOY1V61BEDT7dITjeJTQyjZ+bsE+4e8k0crsluz2rmVayHsMKWbjMWxobvY20rlaovyVDtmN3PnVEmNu5n5dl4ak4NVRastmqhf7fi2eD3TyXkPqb0znnMV7l4sIzSHVnSaUBd2deVgxp6NKF4r/BNYVzn+CnSJg0krq/dBWWJ/7V7V4+YQoGJ4GUK64Rn3Q1BdkKfkoBs0k/vvR3TA9sAQFsJVQXPhH8U2L1h1rV6cNQLghWgHP9PrN546UdktlYVvDdrzLK/wpOtol4ZiBvI/IC5AJQ0WBk/vs4pUblI78TiInQ8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(261028144727099003)(56012099006)(261021123027099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UUpYa1FtekdUa1JBRzNHNmt6anJXTjRTbjF3bmpzRjNFQ2xyM1dTME5keUdE?=
 =?utf-8?B?MEZVY1dqZ3VaRmVrdStpUWhkQWlKVkttRUJadEhSbks1aUNDMXpEOVZRVkp1?=
 =?utf-8?B?TTZqQkhJYVFMZEE3NlRmVndBVkVaT0ZXekJONmx3UlQ5OTN6QXY2RDByVW05?=
 =?utf-8?B?dG1TY20zdEhwT0R0dkU2d0Nhbkwzbytsam81R3VYUkFjR2QxVXhOQXJYdmdL?=
 =?utf-8?B?amJ6ekd5enYyZ2VZU3A5eUtvU1ZIWlNNS2hzR0tNSGJWcUpOVmIyczEvK0xX?=
 =?utf-8?B?bXozbW9qM3d1ckJDRHVadE1rdHVuN050R2NjNThsZXVIRU1VbUZadnV5c0lK?=
 =?utf-8?B?d2tsUmpqOTFZQnJBT2x0bnpwdGcvWnlEci9sb1d3MGlVNTQwQUw0SXFVNEVi?=
 =?utf-8?B?eXlkV0FuUXJiN24vcGNPWnc2VG9FNjdjUVZZODlJc3FsSHUzMVdoeWFlNExV?=
 =?utf-8?B?NHYzb2kvU3ZibFVZL25qN1lKaEt1a2VKYW5BbUNCbUx6cFl2L1pBR1ZJd0pZ?=
 =?utf-8?B?VTRKVmtWMG1LNFVBOS9nNUdYK01UUFZFU1k3bUdIRHVNREgwUjQ0ekhMT3RH?=
 =?utf-8?B?TlZiZ294dzdEaUNSdk5FSy9FTjhlM3Y1MXZ4UFFPUGVQdlZ6Vkgxc2RlUTlK?=
 =?utf-8?B?V0MvWFMzVjFwNE9KZ21kRkN2TkpLeVFVNWRpek1mNVFtSVBqcktKSGhYdzhF?=
 =?utf-8?B?Q2hVdHd3bUt4SWo3OC82ZGYxaFZ3OExKSzdEdW9ZVnY1QmRURndRZFUrWUE3?=
 =?utf-8?B?Q0d1WUs0S3Z4ZDE2Z2lKL20zSWdhcUFlWm9oVkJmZ29KVUJDa0hiUmRoMzFn?=
 =?utf-8?B?cERvd2lEWjhQZTZaTHNmdE04c1NmOUcrd0pXdmFlUjZ4N3FuYzdUNkF6dHJT?=
 =?utf-8?B?NkpDSkxlWTJ0cUs2dEFpRUNtQlZmamJEd0JPNHNEbmRpMTJPa2svc1FNUktO?=
 =?utf-8?B?TndQM1R1MVF6SUpYVW5TYmZzR3YwYUVLdmRXZkI2ZDB0VENvMUszM1FueEs5?=
 =?utf-8?B?OTE0MDBiTSs5UWtYUWFySXowQm5OU1JDS0tDUUIwTS81bEMrdzc1eDh1MUNB?=
 =?utf-8?B?OFFRUVJlcjNwem1iUU1sS1RxdHBIOUQ3ZGZnSytaQ0ZkM3h1aDVqR0RhVnpX?=
 =?utf-8?B?WUlxMzdTL3JDWnRFZ3NQUW9QSGRJWTVyL1dlYTQxaXlNK0hncWdsbWVHaTlj?=
 =?utf-8?B?TlgrcUpDT2lpNWxWaGc1N3AyOGFNL0tQVUkrMlZGdTB1THNMTjFWNWtlSTB2?=
 =?utf-8?B?RGQ5bHVUUERLMm1qVi82b2J0R0p2eHRpQ0V4VlAzcEM0UmV1cFlONDZlY0FQ?=
 =?utf-8?B?VUs2cndabUFxVFlCNERLWkJGTDN6ZFNoa0xrazdKd25oSXQvc1U1VU40NVZm?=
 =?utf-8?B?MTI5cUw2aEM1ckZQWUgzcU9ZMHlNM2VCUC9YRWordWp4dU1UeHpGczFoMnFv?=
 =?utf-8?B?Wk9PQ1NBSVQyRERJT2ZBNG94NEdlRGRZaEtvdkwzNXZDUFhDV3VsV3NobXJI?=
 =?utf-8?B?VVl4Vm1aYytMRzBYTkpsTEUxNUc1Rit3WHNqVXRxNDJVYTZhbmtSeWdIeXJM?=
 =?utf-8?B?RXhkZUEraUxIQnJrblFQM21TdkliQjB5RjZldjF4TG4rL2tyd1VteFJaMVVj?=
 =?utf-8?B?dE4vVzhVbldkbzZ0UC9rMEFHVjdTUi8xT3JQTE5LWk9JSUU3NzZidytCT3Ev?=
 =?utf-8?B?WTMyeFFMT1lVTXlWTENkallkbUdMd01HRWtUbktIdGx3a3pNQ2I3SXNkRWR1?=
 =?utf-8?B?Q1hxTVZHQ2UzUXdBWVRUYkQ1cUhpWW1LM3dsb2RRY2dvZ1E4NnllQkJQQ3BW?=
 =?utf-8?B?YmVySHZtV21ubml2MndvK1R5THgxcnZDRlhaV0FwV0hiRFBjV2ZOQXZpa1V4?=
 =?utf-8?B?Uk5GN0tDNnFEazdPZ0pRaUJtNldqZCtGWjlZVlBPMFlGMUxvRWp1WnZ5SlRn?=
 =?utf-8?B?enltSUJCVW9XZUZqWE50UGpMR3Qwc3R4THpUZU1HTENaY2NRQ1FxWUZuQS94?=
 =?utf-8?B?YTRSTzZ1S3d3ZmREeUVxSW9DOTV0ZmF6NkdrUEJKL0oyNW8xZUE3VlJkb1Fq?=
 =?utf-8?B?a2lvRTlQVzE3OHBTK0FzMUdWVFg4QzVINWFCY2Z4aWFSUFh5VTlhWlVBb0c2?=
 =?utf-8?B?d0Ewd1lVTk94enpLUE02a3BpbnVveHY5UVB2cTFsWHdyM0hsMW91aEhSTnFW?=
 =?utf-8?B?cGZacjE5dG1IbFg0TGZCT1dTTEhqYU5DaVpkVEpBeldXR0didGxURlJTQklI?=
 =?utf-8?B?WGhPaGYxTnJzUkxRMVdvL2ZDcEJlNjFWQzEwbjhqdWNrOEt6UHNyK0Jrbnpo?=
 =?utf-8?B?amNQWU5mSlk0NFo0TVQ5RGpYNlJiUUI1dUZhSzFZVWMzZ2dhb1dURkM4bStS?=
 =?utf-8?Q?qn4B4k6l4uPV/uwA=3D?=
X-Exchange-RoutingPolicyChecked: aWKz8VXuGjoy0jnTvGk1m9MzW5B0gY1YoJ51GgKc33YQUIrfU1sCVuSQza2LwPO0AgLrYX5v34lEVomayHmlZrv5PbL7zcxyPGNJ1l4Bmq+ELyl0Ta1alKTlwE+OGFDr45I6Do7r2Cu3Afy4CUdIJA8T7FNbMxGaJZaEKozS1ptjAAVQZTQmopXo0j1jZduP61rPRAZvVHEv2TuYeZ/u6tbyLFGTGuqir9oqzqB6q0az1KvNIOSeyNObi3Pln2AdYql2p5Mt9hWhXZrM8kLojJZgjS1jQ539IJe2WOsu/L25b2sXtlSNofxWiHXuosW5UTYYY1GY8M4IEzIJAHdZqQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: ade6e115-ea89-4062-3f76-08df57e8503f
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 00:39:00.2289 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EQ6U0NetH15ZDKaD1XMDxejv4mCjwwm2StXVf0JHyT13+0Gu7pTTljw93GbifbGSON+tjsdhEuELFvBGGWLDVw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR11MB6388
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 01:22:39AM +0100, Danilo Krummrich wrote:
> On Fri Dec 11, 2026 at 8:41 PM CET, Sanjay Yadav wrote:
> > drm_gpuvm_free() calls &drm_gpuvm_ops.vm_free and then drops the
> > &drm_device reference taken in drm_gpuvm_init(), both in the context of
> > the last drm_gpuvm_put(). That put may come from atomic context, or from
> > a driver worker that the &drm_device release path waits for, in which
> > case dropping the last device reference there deadlocks.
> 
> GPUVM should not outlive driver unbind, there's no value in having a GPU virtual
> address space manager after the hardware is gone.
> 
> I don't see why the final drm_gpuvm_put() should come from atomic context, it
> should come from IOCTL context (e.g. VM_DESTROY) once the VM is idle or when the
> device is unbound (i.e. remove()).
> 

I'm not sure it we can put from atomic context but at least bug report
the issue is the final VM, thus drm_dev_* can come the TTM delayed BO
destroy worker which then kicks drm_dev_* teardown and we try self flush
TTM delayed BO destroy worker and deadlock. 

> Now, a driver may defer the destruction through a worker, e.g. from VM_DESTROY
> for some reason, but it should never come from a worker that DRM device release
> waits for. It should be a worker that driver unbind (i.e. remove()) waits for.
> 
> The lifetime model of GPUVM (despite being reference counted due to the lack of
> alternatives) is *not* shared ownership as in N entities own a GPUVM and it
> lives as long as there are entities.
> 
> It is a bounded lifetime model; it lives from VM_CREATE until either an explicit
> VM_DESTROY or driver unbind.
> 
> This is true for almost every driver private data structure; drivers have a
> bounded lifetime model that goes from probe() until remove().
> 
> Now, I know about the lifetime model of Xe, and that it keeps everything alive
> beyond driver unbind and therefore has to synchronize access of device resources
> at the leaves of the call graph and that it certainly can't be changed over
> night.
> 
> We discussed this, both on the mailing list and at LPC (see also my talk [1]),
> and the correct approach for subsystems and drivers in the kernel is to prevent
> further calls into the driver after driver unbind and destroy driver private
> data.
> 
> That said, I am aware that we have to find a solution that works for Xe today,
> but this patch goes in the opposite direction of how the lifetime model of
> drivers in the kernel works and I don't want this in the core infrastructure.
> 
> We should look for workable options to deal with this within Xe.
> 
> IIUC, currently you have this:
> 
> 	BO worker:
> 	  drm_gpuvm_put()
> 	    xe_vm_free() → queue destroy_work
> 	    drm_dev_put() → device teardown → wait for BO worker
> 
> But if you put your own reference count on struct xe_vm, you can do this
> instead:
> 
> 	BO worker:
> 	  last xe_vm_put() → queue destroy_work
> 	
> 	destroy_work:
> 	  drm_gpuvm_put()
> 	    xe_vm_free() → perform cleanup synchronously
> 	    drm_dev_put()
> 

I think this suggestion is viable.

Thanks,
Matt

> In this case, Xe retains the initial GPUVM reference until destroy_work runs.
> 
> [1] https://youtu.be/3A2vGbc_rxs?t=672

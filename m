Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A0C606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 06:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OM2deT08
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D504D10E351;
	Wed,  2 Dec 2026 06:43:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 053B710FBD7;
 Wed,  2 Dec 2026 06:43:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796193790; x=1827729790;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=jzAb1Xg37b6HGtPHHx4F3oMDkA64tkhWg/L+cxQ5V0U=;
 b=OM2deT08JeAxAH1NIo2f4nET2bLK15M7/aqu+DrGxHnxbm02FdUGFZm/
 wE+kAwyNrUUBfnekueQxyhbuZG2jySQMGoUfjvG3IMBRd2IIBuvBCaTdV
 avJjoqxplYIr0W0MEfhDI8TLBxedRkV4UpgcmF1gnX37pC+fR4ltlx2gj
 6vErcebOXmSXptz8M1XAtCFegWO8aOIPa5T6pcgrXgG67LTjT6jbrMb21
 Zdgq1XrWBqzQztL73NqbjY3OUWramppER4DSvmUV05DmnthjmEMAESsJg
 kfKNl1u3eZ1EuO9zxMCEgvW0C8IbCt6pBvIJcWIBCBQZJ+vVNVtffAoZB w==;
X-CSE-ConnectionGUID: ZsUO6GcSSvWrX4+0Fr7lAw==
X-CSE-MsgGUID: 8+u+UBtmRc65OB89x8sqtQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5119124"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5119124"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 22:43:09 -0800
X-CSE-ConnectionGUID: LX2jjA2YR3CjlgGzNGlxGg==
X-CSE-MsgGUID: uTRVAli8QKGXbL+yCpGIhw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13430745"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 22:43:10 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 22:43:08 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 22:43:08 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.6) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 22:43:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PkHK4np9cooWutaljVpQCE4KTWkj+PFCpV3zeRJHPjLT7N85An8AeH04CGNwVq+c4dnz3QRlJilQ5nugdK4aQAEdyilxCQtGYM0wmLthwDHcF/eiTZ3tFeXIaLZRi1TDh0WLY0ZqUs2QEJZHBNTLoSk9eYDSTNSAihzie8uBKDQv/OKBmuUDZb8ao9UCg46R9IFLLNBPzmSZMS3LzC99pmHmgvqhwGgDookKcON1LZDDitcPVFwtRiKN5ovycZnx3H6DCuPa6JmDHTmQcaoYzycittTb1TqpuvJTVfMUbt/tLyieojsL/0iHMcxdu4Q8+5/STpwU78RVnVrC9akGXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y/OeTkwqedodzyRANZHo1Dw7TRzwYN9DWzzhWDJHHqo=;
 b=Endbu63AMdaEMYKU2bL2bhiyHzyXibxz9Oeb+pzNFa4jMEfZGAnFm26CcL209fJLzW7KkGzoBXQDWTopnjTCbBFEVyHhMEt8BalhjrJg1+jrcm0VCxcRiHr7WvWc24mhyRDrhpPNg9KeskU9S/WVwIpqtOmcpexEIOOhUyI7Q6dSc8o5uu63CuGO/mUzuf5/6iEu5F4S0p7BUHM+ikp9pI4IhIlrXBSWQVV22CiDqd+2vcQz0jKuzON935mCYmSGcaxsdioO12QVq8DMm97APUY5twrG/TirwsPo/c4iJTOPKZ0XM0z4WdWCdGBA0HrLI7X1WsH6a0tpg9rtHjmAOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MW3PR11MB4684.namprd11.prod.outlook.com (2603:10b6:303:5d::14)
 by MW3PR11MB4699.namprd11.prod.outlook.com (2603:10b6:303:54::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 06:43:00 +0000
Received: from MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315]) by MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 06:43:00 +0000
Date: Tue, 1 Dec 2026 22:42:57 -0800
From: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
To: Matthew Brost <matthew.brost@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 Carlos Santa <carlos.santa@intel.com>, Ryan Neph <ryanneph@google.com>,
 Natalie Vock <nat@pixelcluster.dev>, Arun Pravin
 <arunpravin.paneerselvam@amd.com>, Matthew Auld <matthew.auld@intel.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 <linux-kernel@vger.kernel.org>, Thomas =?iso-8859-1?Q?Hellstr=F6m?=
 <thomas.hellstrom@linux.intel.com>
Subject: Re: [PATCH v4 15/33] drm/xe: Add xe_migrate_copy_defrag() for on-GPU
 defrag copies
Message-ID: <aw-98YIu0bglYkR4@nvishwa1-desk>
References: <20261201234915.3305331-1-matthew.brost@intel.com>
 <20261201234915.3305331-16-matthew.brost@intel.com>
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261201234915.3305331-16-matthew.brost@intel.com>
X-ClientProxiedBy: SJ0PR03CA0051.namprd03.prod.outlook.com
 (2603:10b6:a03:33e::26) To MW3PR11MB4684.namprd11.prod.outlook.com
 (2603:10b6:303:5d::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PR11MB4684:EE_|MW3PR11MB4699:EE_
X-MS-Office365-Filtering-Correlation-Id: 663a0769-281f-4312-71b4-08df503f81a1
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|7416014|376014|23010399003|366016|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261021123027099003|261026121527099003|261022105027099003|261026140227099003|261009223027099003|11063799006|4143699003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: lYxVwNQ0GlakbiDao9UpBXcgUljECAhmjUgGNLEGg310SLn6fmYTyPajY5pLnVcEctCFvTU+l4Q/sYbirqYj7GcYOzDLdP5poKtBxCKxzEL3Gm/m79srZUIMJnL1F9J/Dct8DIDJxnb3kLnKxVrgyMZOOTVkdGNhBGkh5R6GGAAnvWLJKOSfuHmq5RRC4v9J+SThMgWkt4/7QJvxhkLU2Rwh8hYO1i/qp0XbmXFiCkHhk86xXf7H6X0UmER2fCP51QhQlNc1/HOW8pvAzUhsVEJU8SzMDEvir4Qw+Y+DRPGJEX40I4gy8ovK8jmO+0IONjvZOmteEW5nnkiZbvoLQ7QRyfxQ65MZ6zGcSkYGLQINfOC2SGg921EgZ9Fx0Mzpl+VMq9ETtMkuj17LUzm8T36CGFrbxvzHXNua1893lt3kPdPE8MXRGE3qHLqKxIo7ReYvx6Yd/Re9Ci1uQWwa1d7V5p1V5bijI5fy1TWK3AtbjCgl9+VR72RpBl395x2OXybJ7j9/BlXJFCr/D1kxTlV6f0FDuO43WuabcJdXyGysxs8IsoJz+uBBKMHT4gkddknn+DobqBsZKRvtPA2ev3Gro5be5C0oajBVMAtmofm9R2uae6uMu7LCUrQUZmuVa95b2DDaQTJXWkhw3ofNhc2l5BN3tEyldOA1s8+pefE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW3PR11MB4684.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261022105027099003)(261026140227099003)(261009223027099003)(11063799006)(4143699003)(18002099003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?XGB+qchtirdSWFGKELQUxywVd2CHj/JZYczZdQjNijbvWHvMDY4+3b4dje?=
 =?iso-8859-1?Q?silPFlGs1JBrmMDlvTIgws801QxlT+Av+6HEM6X/3ojnv++xXOwrUV/K7D?=
 =?iso-8859-1?Q?1IxLXsQ1fUQzDxzoWfs4YLgC0lxq716FbeZP4PlzhipeoMcx7f71jIfHBY?=
 =?iso-8859-1?Q?qVKk1J+oUWUK2rHmk64+TR47BNAkeKhiXw7VgKwpbL/7+frk6JS+69yh2r?=
 =?iso-8859-1?Q?SKrILinUt8yyejGj5miCQv6v5BprAkYrS++QqeSP9i0AOHzEAlbjwECk0C?=
 =?iso-8859-1?Q?JTOGUcGyQLG9eqNUOvJvO+7rWdtIbFTXJBEPPIL3/ROUJzaTCPw2atcdXX?=
 =?iso-8859-1?Q?YxIK6T/RkY7fh8xnCwRoRgl87GoRH9lmuDZr2cbtoXlcZmn1pRNdiLccN3?=
 =?iso-8859-1?Q?tIyLbXXeQoz5MNV7yZaLaXM6Rc8lefr6OOQi3uKk0cBKJ3+fF4ycOvB6H6?=
 =?iso-8859-1?Q?Koj5h+e/TZghC8z3kWg8qBfC7W26pEejhiaXL+6IEbcnxAZWEQ8ZRXc6cv?=
 =?iso-8859-1?Q?Yjx8ta9dChRI42XDBz7cWwZIN9v9q+RmZ6piZYPDMvzmxeNoeZuY4Xi2h3?=
 =?iso-8859-1?Q?fRmjYvC4zijLGRywmr0B2dZDkmJSx7PTLZbJj1lawWtqUHXVJkL8fe0YhF?=
 =?iso-8859-1?Q?Xp8jXsGbq6RN5CpvHtZ5LdNF55ZFONuZ+2aJtlgx5sLxOFC2mFo5Wa0imy?=
 =?iso-8859-1?Q?b3nuQ12E4WXKh+QvaU5LY7qNOvpeeSfu2nOKG8vZq37INEqTG+PF7CyL/j?=
 =?iso-8859-1?Q?lTiIKMFfo53SbzMbHoHO3GCpz2rUwqBVp4e12HmZI6+nHHg8x8+U2eBqFN?=
 =?iso-8859-1?Q?PBmnpQ6WPpYtxrNAHsuo8OH203J6wWp5+4F90JW+4QQJWGdX/UwLF7OZlB?=
 =?iso-8859-1?Q?u0V/7YNXjsNRP76Cq+ALbUUWPaR8azQuO91GwQXAgBQa3/XQctDSbbFFP0?=
 =?iso-8859-1?Q?1C46zJTsPbph7vWj/tAOWFw3btoj/Cc12bd91X0RUoY2Sgt40qv06ACrj3?=
 =?iso-8859-1?Q?0JPmdMPmzOf9CXmQj25PISJa/gQg5qPOPmATJ00IBXv+RjKPbwO4y7XOeV?=
 =?iso-8859-1?Q?pUTuk1On22h8U6VLmLdmgGbFFr4OlleN9QLRCi+h8RrHJq/uIkyn1W1z05?=
 =?iso-8859-1?Q?cm4nyx0m4Sju1FeHZ2TJOUGI+yZ6Wpz87qDpmuswx3u9+P5qGIdP4nk9yh?=
 =?iso-8859-1?Q?8WCCxyfKOmIBlASHLNdSt4lRhE3MqnyrD+9Zi/ux+NwA+K0T7lyf6LKLnD?=
 =?iso-8859-1?Q?d8KUuAZ8SHCadkiQCuAAY9n5j20aWM0NI9eKVOEnuajfOJQPbFU4NbyjXX?=
 =?iso-8859-1?Q?Ea+9otT/wfgDC4P0DF4ykSvqQOBn7yJTdeEP2BHIt8lqHfxj+BgRKZwYF/?=
 =?iso-8859-1?Q?MkmEhEpXBmWC3hSjb+fAAK+twje8glKYH7u/dhVy9AAniLTuTQVnzp3IY9?=
 =?iso-8859-1?Q?1yYBRYZ+ZYcXzNKY1qDlJHMzBgeFmSL2+BndkHIaSKuJo4HEJrQivNup9h?=
 =?iso-8859-1?Q?AEQXP+v7LjN2D/OSL7AmAe3R4aRktrDSO39q3RtbuzKdBdij5UC9NEGlfA?=
 =?iso-8859-1?Q?1Kqz+lRRMgnxgCfKSTNfv2hkIeHwkc38B3iVNg+7wt4B7l5CyvRrIjinGX?=
 =?iso-8859-1?Q?zIcFUwpjgHzG0fI8wFCaTfHqSk4xfaAqMMoS7nyTzZFg9T3KWksFoA8a9I?=
 =?iso-8859-1?Q?q+av2Zwp8fDGZXRJh+2megfEkGuhT349dv5UWGUxAcfpP4ClHgXV23w8Tp?=
 =?iso-8859-1?Q?1X3VCz7fFO8F95Inji+nairGmZi2pMoaHf7aBMF5PbFPS1Nmxg47LnV3vi?=
 =?iso-8859-1?Q?q+0pOn/LI0zlM3+LFrC6SY924gentGMVaMuNs94QZVcO6ruNNBeX?=
X-Exchange-RoutingPolicyChecked: FyKeK4GjXM1E8QGMAa3RkiwCpMPiu4f+eKzyeUU8bnpsEly6oZvMyFEOJ6dVCcCqjMlRLnEe74Yg2KM9BnOC4RZKZdA5YHYk7PrUgEDVry5ykFPy/i9ZijnNVzM80gq6ilugXy5UZDcremQe2sLH0dE+J2ZoD09DxHYWfEG5dHAPgWCosQ3rbN7iYk9KX6RD3oFHywz1xYeJ1ui1Z33wd5nQdkkklxGYwQaImvLS2fps6hv0B3ZeTPEI8Uo0x69z9EaTTq2ehRLFZ86XxV8AIFptVy47FgOxIwb8GW1Ry0b538+zDa5d0Lmu2CGIZcV7IqvrDgSsQlCMsuDWdF8O1A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 663a0769-281f-4312-71b4-08df503f81a1
X-MS-Exchange-CrossTenant-AuthSource: MW3PR11MB4684.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 06:43:00.0778 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qo1rXhS73R6mUW3YLD9Vf52CVjwZD5I0H4Th6H6siVrLx750VxPwu2FeIh17xRfG5KHXL58ufb6QDywrmRheUCdCT2ID5KuR8ie3ts7tv9ik7yPXWCZ6lcQmTHwT4kLP
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR11MB4699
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 03:48:57PM -0800, Matthew Brost wrote:
>Add xe_migrate_copy_defrag(), a copy helper for the upcoming page
>defragmentation path where a single BO has its backing reallocated at a
>more beneficial page order and its contents must be relocated from the
>old pages to the new ones entirely on the GPU.
>
>The contents are relocated in up to two passes:
>
> - Data pass (always): copy the data pages verbatim. The pages are
>   mapped without the compression PAT, so the (possibly compressed)
>   bytes are copied as-is rather than being decompressed and
>   recompressed, and no CCS aux copy is appended.
>
> - CCS pass (need_ccs): copy the CCS aux (compression) state. Both the
>   old and new data pages are mapped with the compression PAT so the
>   copy engine accesses the aux state indirectly, issuing one
>   indirect -> indirect XY_CTRL_SURF_COPY_BLT; the data blit is skipped.
>
>The two passes are issued separately because they require opposite
>compression PAT settings on the data page mappings (cleared for the
>verbatim data copy, set for the indirect CCS access), which a single
>mapping cannot satisfy. Both passes run in order on the same migrate
>queue and are captured by the returned fence.
>
>The source pages are passed explicitly via an sg_table argument (the
>old, still populated backing) since they no longer match the BO's
>current backing. The boolean arguments to __xe_migrate_copy() are replaced
>by a single enum xe_migrate_copy_mode, since the copy variants are
>mutually exclusive.
>
>v4:
> - s/struct xe_migrate_copy_flags/enum xe_migrate_copy_mode (Niranjana)
>
>Cc: Carlos Santa <carlos.santa@intel.com>
>Cc: Ryan Neph <ryanneph@google.com>
>Cc: Natalie Vock <nat@pixelcluster.dev>
>Cc: Arun Pravin <arunpravin.paneerselvam@amd.com>
>Cc: Matthew Auld <matthew.auld@intel.com>
>Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
>Cc: Maxime Ripard <mripard@kernel.org>
>Cc: Thomas Zimmermann <tzimmermann@suse.de>
>Cc: David Airlie <airlied@gmail.com>
>Cc: Simona Vetter <simona@ffwll.ch>
>Cc: dri-devel@lists.freedesktop.org
>Cc: linux-kernel@vger.kernel.org
>Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
>Assisted-by: LLM
>Signed-off-by: Matthew Brost <matthew.brost@intel.com>
>---
> drivers/gpu/drm/xe/xe_migrate.c | 133 ++++++++++++++++++++++++++++----
> drivers/gpu/drm/xe/xe_migrate.h |   8 ++
> 2 files changed, 127 insertions(+), 14 deletions(-)
>
>diff --git a/drivers/gpu/drm/xe/xe_migrate.c b/drivers/gpu/drm/xe/xe_migrate.c
>index 23575f9dc651..0f469942ae6e 100644
>--- a/drivers/gpu/drm/xe/xe_migrate.c
>+++ b/drivers/gpu/drm/xe/xe_migrate.c
>@@ -1292,16 +1292,50 @@ static bool is_devmem(struct xe_bo *bo, struct ttm_resource *res)
>
> 	return true;
> }
>+/**
>+ * enum xe_migrate_copy_mode - Mode for __xe_migrate_copy()
>+ * @XE_MIGRATE_COPY_NORMAL: Regular copy of data (and CCS aux state if needed).
>+ * @XE_MIGRATE_COPY_CCS_ONLY: Only copy the CCS aux state, aliasing the
>+ * destination data mapping to the source (used when the data pages are shared
>+ * between src/dst).
>+ * @XE_MIGRATE_COPY_VRAM_RESOLVE: Decompression (VRAM -> system) resolve;
>+ * always uses the compression PAT index for the data copy.
>+ * @XE_MIGRATE_COPY_DEFRAG_DATA: Defrag move pass that copies the data pages
>+ * between two distinct page sets (old @src_sg pages -> new pages) without
>+ * touching the CCS aux state. The data pages are mapped without the
>+ * compression PAT so the (possibly compressed) bytes are copied verbatim
>+ * rather than being decompressed and recompressed, and no CCS aux copy is
>+ * appended; the aux state is migrated separately by the
>+ * @XE_MIGRATE_COPY_DEFRAG_CCS pass.
>+ * @XE_MIGRATE_COPY_DEFRAG_CCS: Defrag move pass that migrates only the CCS aux
>+ * state between two distinct page sets (old @src_sg pages -> new pages). The
>+ * data blit is skipped (the data was copied by the
>+ * @XE_MIGRATE_COPY_DEFRAG_DATA pass) and both the source and destination data
>+ * pages are mapped with the compression PAT so the aux state is copied
>+ * indirect -> indirect. The two defrag passes need opposite compression PAT
>+ * settings, which is why they cannot be combined.
>+ */
>+enum xe_migrate_copy_mode {
>+	XE_MIGRATE_COPY_NORMAL,
>+	XE_MIGRATE_COPY_CCS_ONLY,
>+	XE_MIGRATE_COPY_VRAM_RESOLVE,
>+	XE_MIGRATE_COPY_DEFRAG_DATA,
>+	XE_MIGRATE_COPY_DEFRAG_CCS,
>+};
>
> static struct dma_fence *__xe_migrate_copy(struct xe_migrate *m,
> 					   struct xe_bo *src_bo,
> 					   struct xe_bo *dst_bo,
> 					   struct ttm_resource *src,
> 					   struct ttm_resource *dst,
>-					   bool copy_only_ccs,
>-					   bool is_vram_resolve,
>+					   struct sg_table *src_sg,
>+					   enum xe_migrate_copy_mode mode,
> 					   bool intr)
> {
>+	bool copy_only_ccs = mode == XE_MIGRATE_COPY_CCS_ONLY;
>+	bool is_vram_resolve = mode == XE_MIGRATE_COPY_VRAM_RESOLVE;
>+	bool defrag_copy = mode == XE_MIGRATE_COPY_DEFRAG_DATA;
>+	bool defrag_ccs = mode == XE_MIGRATE_COPY_DEFRAG_CCS;
> 	struct xe_gt *gt = m->tile->primary_gt;
> 	struct xe_device *xe = gt_to_xe(gt);
> 	struct dma_fence *fence = NULL;
>@@ -1317,10 +1351,13 @@ static struct dma_fence *__xe_migrate_copy(struct xe_migrate *m,
> 	bool src_is_vram = is_devmem(src_bo, src);
> 	bool dst_is_vram = is_devmem(dst_bo, dst);
> 	bool type_device = src_bo->ttm.type == ttm_bo_type_device;
>-	bool needs_ccs_emit = type_device && xe_migrate_needs_ccs_emit(xe);
>+	bool needs_ccs_emit = type_device && xe_migrate_needs_ccs_emit(xe) &&
>+		!defrag_copy;
> 	bool copy_ccs = xe_device_has_flat_ccs(xe) &&
>-		xe_bo_needs_ccs_pages(src_bo) && xe_bo_needs_ccs_pages(dst_bo);
>-	bool copy_system_ccs = copy_ccs && (!src_is_vram || !dst_is_vram);
>+		xe_bo_needs_ccs_pages(src_bo) && xe_bo_needs_ccs_pages(dst_bo) &&
>+		!defrag_copy;
>+	bool copy_system_ccs = copy_ccs && (!src_is_vram || !dst_is_vram) &&
>+		!defrag_ccs && !defrag_copy;
>
> 	/*
> 	 * For decompression operation, always use the compression PAT index.
>@@ -1331,6 +1368,12 @@ static struct dma_fence *__xe_migrate_copy(struct xe_migrate *m,
> 			    xe_device_has_flat_ccs(xe) &&
> 			    GRAPHICS_VER(xe) >= 20 && src_is_vram && !dst_is_vram);
>
>+	/*
>+	 * The defrag CCS pass migrates the aux state from the old pages
>+	 * (@src_sg) to the new pages with both sides accessed indirectly, so
>+	 * keep both src_is_pltt and dst_is_pltt set (no direct staging side).
>+	 */
>+
> 	/* Copying CCS between two different BOs is not supported yet. */
> 	if (XE_WARN_ON(copy_ccs && src_bo != dst_bo))
> 		return ERR_PTR(-EINVAL);
>@@ -1339,7 +1382,7 @@ static struct dma_fence *__xe_migrate_copy(struct xe_migrate *m,
> 		return ERR_PTR(-EINVAL);
>
> 	if (!src_is_vram && src->mem_type != XE_PL_STOLEN)
>-		xe_res_first_sg(xe_bo_sg(src_bo), 0, size, &src_it);
>+		xe_res_first_sg(src_sg ? src_sg : xe_bo_sg(src_bo), 0, size, &src_it);
> 	else
> 		xe_res_first(src, 0, size, &src_it);
> 	if (!dst_is_vram && dst->mem_type != XE_PL_STOLEN)
>@@ -1348,7 +1391,8 @@ static struct dma_fence *__xe_migrate_copy(struct xe_migrate *m,
> 		xe_res_first(dst, 0, size, &dst_it);
>
> 	if (copy_system_ccs)
>-		xe_res_first_sg(xe_bo_sg(src_bo), xe_bo_ccs_pages_start(src_bo),
>+		xe_res_first_sg(src_sg ? src_sg : xe_bo_sg(src_bo),
>+				xe_bo_ccs_pages_start(src_bo),
> 				PAGE_ALIGN(xe_device_ccs_bytes(xe, size)),
> 				&ccs_it);
>
>@@ -1399,7 +1443,8 @@ static struct dma_fence *__xe_migrate_copy(struct xe_migrate *m,
> 		}
>
> 		/* Add copy commands size here */
>-		batch_size += ((copy_only_ccs) ? 0 : emit_copy_cmd_len(xe)) +
>+		batch_size += ((copy_only_ccs || defrag_ccs) ? 0 :
>+			       emit_copy_cmd_len(xe)) +
> 			((needs_ccs_emit ? EMIT_COPY_CCS_DW : 0));
>
> 		bb = __xe_bb_new(gt, batch_size, usm, !fence && intr);
>@@ -1411,13 +1456,15 @@ static struct dma_fence *__xe_migrate_copy(struct xe_migrate *m,
> 		if (src_is_vram && xe_migrate_allow_identity(src_L0, &src_it))
> 			xe_res_next(&src_it, src_L0);
> 		else
>-			emit_pte(m, bb, src_L0_pt, src_is_vram, copy_system_ccs || use_comp_pat,
>+			emit_pte(m, bb, src_L0_pt, src_is_vram,
>+				 copy_system_ccs || use_comp_pat || defrag_ccs,
> 				 &src_it, src_L0, src);
>
> 		if (dst_is_vram && xe_migrate_allow_identity(src_L0, &dst_it))
> 			xe_res_next(&dst_it, src_L0);
> 		else if (!copy_only_ccs)
>-			emit_pte(m, bb, dst_L0_pt, dst_is_vram, copy_system_ccs,
>+			emit_pte(m, bb, dst_L0_pt, dst_is_vram,
>+				 copy_system_ccs || defrag_ccs,
> 				 &dst_it, src_L0, dst);
>
> 		if (copy_system_ccs)
>@@ -1426,7 +1473,7 @@ static struct dma_fence *__xe_migrate_copy(struct xe_migrate *m,
> 		bb->cs[bb->len++] = MI_BATCH_BUFFER_END;
> 		update_idx = bb->len;
>
>-		if (!copy_only_ccs)
>+		if (!copy_only_ccs && !defrag_ccs)
> 			emit_copy(gt, bb, src_L0_ofs, dst_L0_ofs, src_L0, XE_PAGE_SIZE);
>
> 		if (needs_ccs_emit)
>@@ -1513,7 +1560,64 @@ struct dma_fence *xe_migrate_copy(struct xe_migrate *m,
> 				  bool copy_only_ccs,
> 				  bool intr)
> {
>-	return __xe_migrate_copy(m, src_bo, dst_bo, src, dst, copy_only_ccs, false, intr);
>+	return __xe_migrate_copy(m, src_bo, dst_bo, src, dst, NULL,
>+				 copy_only_ccs ? XE_MIGRATE_COPY_CCS_ONLY :
>+				 XE_MIGRATE_COPY_NORMAL, intr);
>+}
>+
>+/**
>+ * xe_migrate_copy_defrag() - Migrate a BO's backing to a reallocated page set.
>+ * @m: The migration context.
>+ * @bo: The buffer object being defragmented. Both @src and @dst belong to @bo.
>+ * @src: The source TTM resource (the old backing).
>+ * @dst: The dst TTM resource (the freshly reallocated backing).
>+ * @src_sg: Scatter-gather table of the source (old) backing pages.
>+ * @need_ccs: Whether the BO has CCS aux state that must be migrated too.
>+ *
>+ * Used by the defrag path where a single BO has its backing reallocated at a
>+ * more beneficial page order. The contents are relocated from the old pages
>+ * (@src_sg) to the new pages (the BO's current backing) entirely on the GPU,
>+ * in up to two passes:
>+ *
>+ *  - Data pass (always): copy the data pages verbatim. The pages are mapped
>+ *    without the compression PAT, so the (possibly compressed) bytes are copied
>+ *    as-is rather than being decompressed and recompressed, and no CCS aux copy
>+ *    is appended.
>+ *
>+ *  - CCS pass (@need_ccs): copy the CCS aux (compression) state. Both the old
>+ *    and new data pages are mapped with the compression PAT so the copy engine
>+ *    accesses the aux state indirectly, issuing one indirect -> indirect
>+ *    XY_CTRL_SURF_COPY_BLT; the data blit is skipped.
>+ *
>+ * The two passes are issued separately because they require opposite
>+ * compression PAT settings on the data page mappings (cleared for the verbatim
>+ * data copy, set for the indirect CCS access), which a single mapping cannot
>+ * satisfy. Both passes run in order on the same migrate queue.
>+ *
>+ * Return: Pointer to a dma_fence representing the last copy batch, or an error
>+ * pointer on failure.
>+ */
>+struct dma_fence *xe_migrate_copy_defrag(struct xe_migrate *m,
>+					 struct xe_bo *bo,
>+					 struct ttm_resource *src,
>+					 struct ttm_resource *dst,
>+					 struct sg_table *src_sg,
>+					 bool need_ccs)
>+{
>+	struct dma_fence *fence2, *fence =
>+		__xe_migrate_copy(m, bo, bo, src, dst, src_sg,
>+				  XE_MIGRATE_COPY_DEFRAG_DATA, false);

NIT...Passing false to 'intr' here and below is fine, given defrag worker
context can't be interrupted. May be add a line of documentation just in
case tomorrow if someone tries to defragment from a interruptible context?

In anycase,
Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>

>+
>+	if (IS_ERR(fence) || !need_ccs)
>+		return fence;
>+
>+	fence2 = __xe_migrate_copy(m, bo, bo, src, dst, src_sg,
>+				   XE_MIGRATE_COPY_DEFRAG_CCS, false);
>+	if (IS_ERR(fence2))
>+		dma_fence_wait(fence, false);
>+	dma_fence_put(fence);
>+
>+	return fence2;
> }
>
> /**
>@@ -1522,7 +1626,7 @@ struct dma_fence *xe_migrate_copy(struct xe_migrate *m,
>  * @bo: The buffer object to resolve
>  * @res: The reservation object
>  *
>- * Wrapper around __xe_migrate_copy() with is_vram_resolve set to true
>+ * Wrapper around __xe_migrate_copy() with XE_MIGRATE_COPY_VRAM_RESOLVE
>  * to trigger decompression if needed.
>  *
>  * Return: A dma_fence that signals on completion, or an ERR_PTR on failure.
>@@ -1531,7 +1635,8 @@ struct dma_fence *xe_migrate_resolve(struct xe_migrate *m,
> 				     struct xe_bo *bo,
> 				     struct ttm_resource *res)
> {
>-	return __xe_migrate_copy(m, bo, bo, res, res, false, true, true);
>+	return __xe_migrate_copy(m, bo, bo, res, res, NULL,
>+				 XE_MIGRATE_COPY_VRAM_RESOLVE, true);
> }
>
> /**
>diff --git a/drivers/gpu/drm/xe/xe_migrate.h b/drivers/gpu/drm/xe/xe_migrate.h
>index 0bf94f5b388d..70451392e0a7 100644
>--- a/drivers/gpu/drm/xe/xe_migrate.h
>+++ b/drivers/gpu/drm/xe/xe_migrate.h
>@@ -11,6 +11,7 @@
> struct dma_fence;
> struct drm_pagemap_addr;
> struct iosys_map;
>+struct sg_table;
> struct ttm_resource;
>
> struct xe_bo;
>@@ -59,6 +60,13 @@ struct dma_fence *xe_migrate_copy(struct xe_migrate *m,
> 				  bool copy_only_ccs,
> 				  bool intr);
>
>+struct dma_fence *xe_migrate_copy_defrag(struct xe_migrate *m,
>+					 struct xe_bo *bo,
>+					 struct ttm_resource *src,
>+					 struct ttm_resource *dst,
>+					 struct sg_table *src_sg,
>+					 bool need_ccs);
>+
> struct dma_fence *xe_migrate_resolve(struct xe_migrate *m,
> 				     struct xe_bo *bo,
> 				     struct ttm_resource *res);
>-- 
>2.34.1
>

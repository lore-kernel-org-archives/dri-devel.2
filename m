Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A62606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oArUHPcW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 516FA10E3C9;
	Tue, 15 Dec 2026 23:57:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA77610E0D9;
 Tue, 15 Dec 2026 23:57:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797379040; x=1828915040;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=ACwL2WaxmH4TiyxcHXq+RCO4OBJE8LYA3TjrPYVZM3c=;
 b=oArUHPcWU7KXvm0pz6WVxK3295tZEq7nE83qrdZqlnpME0kR4qzcwLrL
 dCzOuXsrfZBpXoBEoe2i2vkmOGYZTqSkOcwYC4YwvYE3Oo4CdOzBn7Klk
 kXc/4fliPvAE+s4rcO7zb5a5UvFT3NKQKrFPjD7g0Kn+MTN1LbEys1ijZ
 x5RVEOB6923oJl4hXqsJndwSFFUM33OJQNM3coTP23vgRxe28O7eQYM94
 iTJrSOQgX8Owy03Rt2VrcVIhmyFd+we+5P2aSXwOP/eI/TZr6nS86DqqL
 zPmr0TqZjVCNq8PyojR4DzF6bcQQi3AJz5m79Q1KU3Pqs4tPRbszlmD2P w==;
X-CSE-ConnectionGUID: KGXQhS7NTz6/h4aOduBFxg==
X-CSE-MsgGUID: /eWRfZ59TvG+3Y+WeT8nNA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6424316"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6424316"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 15:57:04 -0800
X-CSE-ConnectionGUID: aY812TZWRwm/NxrLDw1pgA==
X-CSE-MsgGUID: iM1huf0GTB6DjDN8TLy6xQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; d="scan'208";a="16962115"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 15:57:04 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 15:57:00 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 15:57:00 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.55) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 15:56:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BaKwvso51KQ2bx/hEsTtEz9CH4D4hjpTbi7XBSEfWDAXg5s7Wu3VpsdQi4suqhWs8+vjBju+QdU4avE+/2INYNEHemaaoWvktpYSaGUG9Isc9ieG6xka2lq/DJxBoD4GhBL7B4IzyTpwTs2jTocw0Y3gD3rQuO1WavIaXRkaX2o2S0F5+l93GZIj9Y6TScYBtk+yaB6Tu5wGm53ELadJ1G4FJlKidcBOByReImfzkfvTC+CEJ8qhP4a6OUXY3yumeP0sAP5AUu/tdd9QX2XYyzu5uP3nluLqzrhJAH/+yJnGVM2lQB0zVrp5g5D/ajS5P1uX6s8QptdW91t9Pstu0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ACwL2WaxmH4TiyxcHXq+RCO4OBJE8LYA3TjrPYVZM3c=;
 b=UJE9tXSBV8WCFSK0HWbdAciE+RCuNWWAAkwTxb58sf58CN8GH3APkmcrigwnL1P+RByVv6T1hPJA/P0rJuNvoBqkhw/APaTF66huTOYfkwzsyZ/GsKX7WhcE25r0tXddS8rfISeoEEDZKNMXy5b3UPsyhBUxQwe8Oe4XgbzocZZQKu0tAP40+nShrokifPqNGa5ChpRp+dUBPE5G1/ZDwuA14mO0/fF/2Nz0GjehZbpFmgtLyFCJQ9541FrfKLGhF6C8pHnUjjlH94CpQlth68Rxi8jtkZHDK7JGNBpDp0Q+fN73gGrLHUHrXLeB+thsfphjAiIr/LgU6p5g7WeMLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by SAAPR11MB845451.namprd11.prod.outlook.com (2603:10b6:802:303::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 23:56:53 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%3]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 23:56:52 +0000
Message-ID: <d29c1bae-3d33-47c3-90f4-304b2c54e79d@intel.com>
Date: Tue, 15 Dec 2026 15:56:50 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/i915/gsc: zero MTL HECI header before emitting command
To: Ward Vandewege <ward@jhvc.com>, <intel-gfx@lists.freedesktop.org>
CC: <dri-devel@lists.freedesktop.org>, <suraj.kandpal@intel.com>,
 <alan.previn.teres.alexis@intel.com>, <rodrigo.vivi@intel.com>,
 <joonas.lahtinen@linux.intel.com>, <tursulin@ursulin.net>,
 <uma.shankar@intel.com>
References: <20261213234142.9060-1-ward@jhvc.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261213234142.9060-1-ward@jhvc.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0205.namprd03.prod.outlook.com
 (2603:10b6:a03:2ef::30) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|SAAPR11MB845451:EE_
X-MS-Office365-Filtering-Correlation-Id: cee5ddce-79c6-4d53-320c-08df5b07177b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|56012099006|11063799006|5023799004|6133799003|18002099003|22082099003|261021121427099003|261028144727099003|261026121527099003|261022105027099003|261026140227099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: E1oi+dtHyumzIZ+meWdxabwRTOSyqjvUnKQ+rCp1ihXbHDVMmKKphq8hhueWoZnaMQpDyYXRz6cbeuyfND0drgIOYhBEejgzKdK9wIqnEySixA4dgWDbBL8Een/IWfC9Ry56vUTU5v9F84niVr4jlN2voKIeB8+j5WYnZmiB13/mJux/UDggZby4lLU1waEgM5rSDSf+b3GvqbVhGaNeupEUc2qBta8twS7lDKn3kJuWj4FW4p9zUX3SGUqqt6V6OlsKibdTNDndtMm6Za52UbJrKwZZYt4IH1jsQ+xqGNgS0Uuk6JAnQX3HrQ7orkKc5c68MWvqyt5yzjzsj7baqdwVdmDssaVvaVdTU9jVk8K8Qi3Si2TtTJqKlErGH6zl4kvtGj6yk/A3qHtGoLryBHrBndTCoTralop1Vow4nZTDcKN7sM8jBvg3tgOXj00mgVHiU61HojD1pJBquGo0zrvVno2uOfJl9sbUO6AlgD8hn+X4FzH0yKkcdkEuj5Cucm8ufQY7OeAtKKQTvn4lqn/tF0Ow3nGvL25SLyuHgyv+IJpXqs6rjKzX+WsZX9nIVwU4CluNdN/xiX5bAA5wtj4A/nPDwNto9YC4e5bmPSs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(56012099006)(11063799006)(5023799004)(6133799003)(18002099003)(22082099003)(261021121427099003)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261009223027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eEY5aEVZeWs1WDE4eEU0ZDY3dHRzVnZ0b0hWY1poNFZWWk91TkV3SGpHK2ND?=
 =?utf-8?B?eGoza3NONUI2SDRlY1lyZSsvWXJHOHFFbWV1VThYSjVIUGpmMWU4NHpwQ081?=
 =?utf-8?B?QXViSi8xSmdHcHNzWDNPb1V0RXFreDhIekdxUVVMcG9DOWN2ZXZtaG5FSGg0?=
 =?utf-8?B?VHJCd3NKbjBjV2RjS0hSQ1ZDeGF1d0Nvb0tmM1pWaWNqb2hUUnh0K01SaUd0?=
 =?utf-8?B?SWZraGhjSGJrTDM0SEZXT3pTSTJZZG52VC9DMnRGMjBKSG1mZC9YN0piSThr?=
 =?utf-8?B?Z1RURWZUZnNYSmxjNUN6WFI5ZDd1VUtaU2x3MWYyMTRGSGQ4c2EwL3Y1UVhi?=
 =?utf-8?B?TlM4Tnc3NmtiYXpYZi9OR3dsQS9MYVpxeWh3TmhoMmwwWFBkQkNiUHQ2VWlG?=
 =?utf-8?B?bVpxUkxtRXRpaWNsby8vTzRrK0U0dzFsVEFLUndkazRRN1BpeXZ6Y1RDYm5S?=
 =?utf-8?B?b0VFMURndElpN3ZDZStOTUtNRmtmcmt6TnlGbVVEVjhlT3NUejJaTnhvRlJC?=
 =?utf-8?B?L1U4RDFzaWZpTGRIclJYOS94UTFGZzN1dnJUVDdYSmsvcnh5dUFINmVpVTVk?=
 =?utf-8?B?WkgvYm1taXl6dWZuZDdBNkl6TlliMmlMREhIZUtpQUo4M3ZDZmRVYXQycVQ2?=
 =?utf-8?B?WVMycHZsQnVlMW9ZL0liOWdkc0dOR0lwZ3c5K0Q3aldWdEdQbFJsMEFjdGpO?=
 =?utf-8?B?RWNPVVY5d3dmeEQwTVpJTWlaSVg0QUdZbi9XOTFUa2ZjV0FVYVNybURFZmYr?=
 =?utf-8?B?dEY5QVBZR0pUc2tEK3NYYWdvOUxRbENLUUlGNW5pOWV6Z05qZ1pKYWpuOEJq?=
 =?utf-8?B?QW0vaUIzMUp6WmdnRElFWVR2cnh0b3h0V0ZDTUp4MEtQNWhPTk9HNXB6RVQr?=
 =?utf-8?B?K2g5alFhLzBUN2Uza2dwL1ZQU1hqc1dkOStoVHFXS3RkVGo5d05Lczcxbkli?=
 =?utf-8?B?Tnp6VmhNNitpUFpXdEJRcXJaeXdoNkFHY2I5WUlsV3REalIzKzlhM1Z2NHpm?=
 =?utf-8?B?M3JiSkN2SEx0ODlzMi82cFM3SEdCUFpHazdNV29QYnhsWWd4Rm52L3I4cE13?=
 =?utf-8?B?citydFl5OVdjcE82UVorcERTanJnUWQzSmZJTDUyUkVkc0lWVUFGNzM1b3Zi?=
 =?utf-8?B?Z0RzM3AwMVBBVWFJSGlTZ0tpUTE3emltU1o1aVNRVWNqYUM1Z0ErVWhGb3NM?=
 =?utf-8?B?dXdkMVZEVVh4V3EyMTF3b0tTcXpONHRRQzY5OFJwOWtwTCsvcG0zclUyNW4v?=
 =?utf-8?B?SG0reEhpWkVabmoySlJPWk5UMys2LzFoME41N3Z5UnJxSlBETzNXME9VN29m?=
 =?utf-8?B?WkJhSVVOaCsrWENXRm9UUFc3RFVXUFFOVW9UVlBVVy9XRVV1K2FTcXpXV1c2?=
 =?utf-8?B?SmQwM1FkNE04bFh2N1BDUkEyLzdVbjU3SEkzVEMvSjlpZjJ1K01oRW8yS1Va?=
 =?utf-8?B?dUFTTHhOeVhET0FtazRCN2JWQ2RVTklyQ2FtUkZLSi94TVZEdmNqUWpWRE1n?=
 =?utf-8?B?dWxHVllYU0ZNZXBPYkZyaFkvTXRjMFZ0NW5ueDR6TnJRT0Z3ZEJKRWROUlB4?=
 =?utf-8?B?ME1nNDFRZ2E2QjF2STFUUjdwcWxYN2FvNTZ5RUJUMldVSFEyRzhIc2tORmty?=
 =?utf-8?B?dUJBalRHMkZJNEpjMEIva0JhQUlEb29kejFiQlFObTBPelNkVGVwa0piZHJY?=
 =?utf-8?B?MGVFT2FXTHZUYTN1YnZmQnd1ZjNQQVVVaWc3a2pQYlVjTHRFL205UHo4ZVkw?=
 =?utf-8?B?ZUdyNmk0VVhsNzhRQ3V0WEgrN2tIcTVPVExlMkNoSFNCOHpmUFJvSEpPU2dZ?=
 =?utf-8?B?ZG9YNnErWXNoeU1uNFYrYm9Vakc3SkhpTFNIVUxNTGhFSkVkSlpuMW84b3d6?=
 =?utf-8?B?enhKSnBNdUt4QlpDcUgzOE1CSDlrckl5ZnozaWNCcVdvbUs4U2t3S3REQVIy?=
 =?utf-8?B?NktXRGJFZmsxcnRQZHoxSjJ5V1V5SjZmTElybS9LaHdmRTFoZkE4QUJmNW5J?=
 =?utf-8?B?eW9nNVZ0Zk5tSGNXVTQwZmpsdEhhdGFWYmpEenRpTmhjbUgrbENtdytBMkxP?=
 =?utf-8?B?OGxBUExLSkpLRFdBbGZaMkFsVXFjOGpQSTRUaFAxUlUrcDd5V2MrVW1SVEZt?=
 =?utf-8?B?cHVHbGpxbTFTOVlzUXZ1SzFnT3hIUW45ekUzQzJsY3hVTGJrMzlvRnkwT3RH?=
 =?utf-8?B?V3dlZ2hZVFFUenNnZXhXdWRXZG02Vi9lTitrSVBWNE5GTmxwOEJiSWxSRWcy?=
 =?utf-8?B?ZVg1enJHSDBvQmZLajIxRVkxdVdYVks5K3dsTmgzaHhVWUFSRTBuNzZ5Vnps?=
 =?utf-8?B?eHFyNXVSaHd5enZwbVkzZVFkUTY0K1ZTOXVzYkdtaEd6M2lvOHo0MTdrVEIv?=
 =?utf-8?Q?tQ6MRfuAmLrAwstw=3D?=
X-Exchange-RoutingPolicyChecked: cN3AuhmfG66EFPUaLjFIMHKNEmR95bpI72YSbYHPT9H/SHYJGVqeKsRJ3kgHsv5fWjjSc4mmYyv6YEHy/myjhxvC7eplD0Bv7vJ1FArwFBIEwbgST/GWBNKsF62D/KizoKrz0UnsL2hqVxOSveBVhAoL+V3cga7ip8pgpfLhHC4eBPEYqqcT2QbaHqucCiTMM0B3GhOqnTDJDrXrzACoN7fKRJHY6UEe5eu6bfwSxZxUwuokfXJ94wjo72YkQFuRAkZPCVG7aAXZ1y/h7FgcbsJZ1ucyteMaZdx6w2ic2HPaL98Lh6UbR/NscOelp+DVN3LHj590PUaRsKLdiSvIMg==
X-MS-Exchange-CrossTenant-Network-Message-Id: cee5ddce-79c6-4d53-320c-08df5b07177b
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 23:56:52.8092 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GnHt/Gr+hpapmyd3uvfJbWCVaqIP29FbmnacvA8g/q+FHaa3I8dFXorUHE/eSDgMdk3/Rtb/3idtTbZ92rZU6fNH5BRwju8wgmb7JvcKat4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAAPR11MB845451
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/13/2026 3:41 PM, Ward Vandewege wrote:
> Unlike xe_gsc_emit_header(), intel_gsc_uc_heci_cmd_emit_mtl_header()
> does not zero struct intel_gsc_mtl_header before populating fields,
> leaving gsc_message_handle, flags, and status untouched.
>
> intel_huc_fw_auth_via_gsccs() reuses huc->heci_pkt without memsetting
> the header beforehand (since commit 08872cb13a71 ("drm/i915/mtl/huc:
> auth HuC via GSC")). When HuC auth receives GSC_OUTFLAG_MSG_PENDING on

Are you actually observing GSC_OUTFLAG_MSG_PENDING being returned by the 
GSC for the HuC load? If so, is it happening every time or only 
sometimes? I coded the handling of that to be future-proof, but that 
wasn't actually an expected return for HuC auth on MTL.

No problem with the code change itself, but I want to understand what's 
happening to make sure we're not just hiding some other issue.

Daniele


> initial boot, msg_in->header.gsc_message_handle retains the handle from
> that session. If GSC firmware is reloaded across S3 resume, submitting
> the new HuC auth request with that stale handle causes GSC to reject the
> packet with a 36-byte error reply ("invalid GSC reply length 36
> [expected 52]", -EPROTO).
>
> Zero *header in intel_gsc_uc_heci_cmd_emit_mtl_header(), matching
> xe_gsc_emit_header(). All five callers in i915 were audited
> (i915_hdcp_gsc.c, intel_pxp_gsccs.c, intel_gsc_fw.c, intel_gsc_proxy.c,
> and intel_huc_fw.c): none pre-populate fields in *header before calling
> intel_gsc_uc_heci_cmd_emit_mtl_header() (intel_pxp_gsccs.c sets
> flags/gsc_message_handle afterward, and intel_huc_fw.c sets
> gsc_message_handle inside its retry loop).
>
> Fixes: 18fd7f8aaedf ("drm/i915/mtl: Add function to send command to GSC CS")
> Cc: stable@vger.kernel.org
> Link: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18084
> Signed-off-by: Ward Vandewege <ward@jhvc.com>
> ---
> Tested on drm-tip (01d648a3f72a) on a Meteor Lake-P laptop (8086:7d55,
> NovaCustom V56, Dasharo v1.0.1) across two consecutive S3 cycles, restoring
> post-S3 HuC authentication via GSC ("HuC: authenticated for all workloads")
> without -EPROTO.
>
> Note: An AI coding assistant was used to assist with source analysis and
> drafting; all drm-tip builds, S3 cycles, and hardware measurements were
> run and verified on physical hardware by the author.
>
>   drivers/gpu/drm/i915/gt/uc/intel_gsc_uc_heci_cmd_submit.c | 2 ++
>   1 file changed, 2 insertions(+)
>
> diff --git a/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc_heci_cmd_submit.c b/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc_heci_cmd_submit.c
> index dabb870dcdb1..c9232dee1f82 100644
> --- a/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc_heci_cmd_submit.c
> +++ b/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc_heci_cmd_submit.c
> @@ -115,6 +115,8 @@ void intel_gsc_uc_heci_cmd_emit_mtl_header(struct intel_gsc_mtl_header *header,
>   	if (host_session_id && heci_client_id == HECI_MEADDRESS_PXP)
>   		host_session_id |= HOST_SESSION_PXP_SINGLE;
>   
> +	memset(header, 0, sizeof(*header));
> +
>   	header->validity_marker = GSC_HECI_VALIDITY_MARKER;
>   	header->heci_client_id = heci_client_id;
>   	header->host_session_handle = host_session_id;


Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD75E606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 20:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WV4IwW3X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 32E1310EA45;
	Fri, 11 Dec 2026 20:47:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 27FC110EA37;
 Fri, 11 Dec 2026 20:47:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797022034; x=1828558034;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=cWOQpE8SXz+mao/yD1iiNEWiZKB64CeQNCesCFzqQfM=;
 b=WV4IwW3XC8KE/9478TwfKV/H8jYc1SsggjFBODnzX0UWKJpdlruIGBJO
 Ro/JjwEDHorLWx32Sx5OxqVqMgHiDP/vXGccXXNzl5ui6B6BIbFlg5RgF
 xH+6r5p8GNH/jmOwgyjz5PQ+wxj9Qm5NXRIcdHKH9YrsfoYvj5Ni1RrQc
 WlvpaGZd6Chalhn12O37mCKe5qtzRsTcCEdIeVhnid6ji9sE2ZVK098cj
 +dROwl5F7EW+YK/NSPe7tMdNI8IC4YQChUQM5bWWIC10c/M2SYGs73W2u
 yXAzeglNuTUfcQ4pSgaXLO9IfRdi0ID7ZmK78Lzx8OQLJuhWlhyICyDy2 Q==;
X-CSE-ConnectionGUID: ml4HdHs1TzGfDd/6uTnMpA==
X-CSE-MsgGUID: V3YjyjGbRsKVUs2YGhQ+SQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5970054"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5970054"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 12:47:14 -0800
X-CSE-ConnectionGUID: FXRkAc/HSOy21B458wPj/Q==
X-CSE-MsgGUID: asEsBirBTBGeXuQmNN3+eA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="7472754"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 12:47:13 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 12:47:13 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 12:47:13 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.16) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 12:47:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eNXvHgYwTCcKkRL6RgDe/eyNT1cngPUtNnQE/erMOqaa0ighL7sgH6uuSpn7e7FURlf+U6z8gMokMwS1MXZHJsS5/pRxagS0sH8E0qxfr4i8Xa4eZJ0wdDct0R9v9GelKbdleJ5laLUqVT7N5XVWwj5w/rsdpqiQdaOCdzUS+NlnNrUgPCOmKIIwcT/gtTYls/hThBvH0pLA60PySZMeM5oVSEIxMw4e6drTAHOOsSxFCA0I4EwWmJrCVrzJEIQCUmD0G5WDGNP5Rb0Kjmk0rKciSov1f4sTph0vDqtwixcdobm6kdpqaUJeiWeq4ZB7sboDD/ftI87b3GG2h3IkGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cWOQpE8SXz+mao/yD1iiNEWiZKB64CeQNCesCFzqQfM=;
 b=tkpW4MmW6Qfp/0vrfaf21JDKxL7pDH1zJtrNqyJymYiquCPdf3ErV/kwISUs8ld6dN5v6qRWbk6n5JgtUHiwJ8JnKfSCN7rSCHAnmmb705P6SSxbY/W4kvgfz+FFc1hAetqm/eQPt9iCO4TuKbnH6YNpudC9giOnnhHOj/bA8RS/Jo1uw1AHcx50rIGWuzzoj8zWJiVCK4GR0orpWNAnxn+UefdDHl409YuHBJYqlCSf9dj5n5yYWqSMMKhdhF6I7ECI4A4aY0CNh/7VYzEsLqAcyIGGMeFi3XUhJEVn+kderpHT4NurNkl9dyLvywvAoTOeix50f+aDUPIuV/1+2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by LV2PR11MB6000.namprd11.prod.outlook.com (2603:10b6:408:17c::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 20:47:07 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 20:47:06 +0000
Date: Fri, 11 Dec 2026 12:47:04 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Bagus Hanindhito <hanindhito@bagus.my.id>
CC: Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, <intel-xe@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: Re: [PATCH 1/2] drm/xe: Limit the sg segment size of dma-buf
 mappings of TT BOs
Message-ID: <axxhSJWxWkfDNLKU@gsse-cloud1.jf.intel.com>
References: <20261208-xe-dmabuf-segsize-v1-0-e2c3d54001b5@bagus.my.id>
 <20261208-xe-dmabuf-segsize-v1-1-e2c3d54001b5@bagus.my.id>
 <axonTU2xuyd+3fW/@gsse-cloud1.jf.intel.com>
 <CAPAXV5mC-mhYs2W-b_UZJgs5cEsXmoE3uEhxmQLfG_rhVdHgxQ@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAPAXV5mC-mhYs2W-b_UZJgs5cEsXmoE3uEhxmQLfG_rhVdHgxQ@mail.gmail.com>
X-ClientProxiedBy: MW4PR03CA0350.namprd03.prod.outlook.com
 (2603:10b6:303:dc::25) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|LV2PR11MB6000:EE_
X-MS-Office365-Filtering-Correlation-Id: b856e7ea-cf86-4206-d42a-08df57c7eb4b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|18002099003|22082099003|261102130727099003|261026121527099003|10067099003|56012099006|261026140227099003|261028144727099003|261102123227099003|261022105027099003|261022113327099003|261022075727099003|261021123027099003|261009223027099003|11063799006|4143699003|6133799003|261021121427099003;
X-Microsoft-Antispam-Message-Info: eA8dqGYH3vM2WBJEpnZ6Cions5OnKh7y5G5Rt5enhaCKqBZaYJWROTqPB38N0pFJ+7W1IPDHcVFfh+Eku3TPYcLx8rvgOrwwUCh0+POkziY4VwcLSz6bbV8QGelZjFPmZr7cuILVS8hj33kwEI7JbMcSIA4/G9GBuyr318TtDaoO+U7bCBU4mCmdaRT9T0YW/SyHoTv1WCb/Vfl+Dx8FiH5GzAfaCrzHIQq/eiy7CbxjIkv09Pd4vRy7xgtDyQb6IHnKMSA+EYMWo6ZhcvipsaENkyjVHk4NAWAOI7j6j4ITGiALQsim31agDRa64twnKA/GPw17D+lwwceMC3RBBavLhkXOrU+5D7J7jI1iy8UBVhTbVnnKBFWNMmkj1jo9LFFmYWUvSv3ycmae9xKwpIf2iRMH5Jqkvu/y3RGPUu+isCYzqdvNvrcClOVGHIeYi5e3bHdCmwjGBc+ZHahoNgcqC1nvo3VkWz/unlQHi9hRoEktcK+JE39MPzCH9x8X1xsR6EmbTyKEAXtyzlpmyWh9lvg7mpZlSe652Pb1fl+CesFebWbntWTAAnbJPhql9ljRfmne/HDikE4Ts9+3jlN4OtIW1xL36wcxy3AtTRMQduum04H1rSPFXjNZUVrW
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(18002099003)(22082099003)(261102130727099003)(261026121527099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261102123227099003)(261022105027099003)(261022113327099003)(261022075727099003)(261021123027099003)(261009223027099003)(11063799006)(4143699003)(6133799003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cnNXWUw4anRiTGsxbG9seUdRM3Z4cC83RVRJTm45U2JaWENrTHo2Tm5PcW5k?=
 =?utf-8?B?dXVnYi9VeENLYlpnRkh2cjUyN0NJdjdYRXFzakdLLzE3eVJyQkVCYVF4QWVp?=
 =?utf-8?B?dG5GRE1iekR5U2dTdUhQYXBKMmZtOWIzNnFnZHJ2dTg3a3lzR2RRNHM4eXlP?=
 =?utf-8?B?cm5qdDh0N1hJeVhyTTNqNWVUdStBSi9vQ1ZGcXRIS3VxQ05ST05pSnpQZmxF?=
 =?utf-8?B?eEwzeWEyaVJtSXR5Z1hHYThXVSsxbS83ZjFDRGxqOVhNb1JHNzFQaERpQjAy?=
 =?utf-8?B?UE9GMnRoVDMvMm9EWWQyR3Z6QXdiY0tCY0xpRFFIcXl3aVRpajFUVjBoN0JT?=
 =?utf-8?B?MVJjZ24rRldKWEZINUV4czljejUyK1BHNTR2UTAvSWIvaWwrMlNBWmNzcytv?=
 =?utf-8?B?clgvbDJuN0hrQkprVGpMb1loLzVkZjh4WFNRL0wvakFNRE0zM2lGV3lIWVdn?=
 =?utf-8?B?dkJEck5Iak45UmpuaE5IbzFzVlpCY0VKNmQrUnNvSFY4cHJYNm82WjJvMTM0?=
 =?utf-8?B?VEcrNzBBdlVXb1ovdm1tQ1hSOEd0VVRBbzdURXI1U2tXOENTbTlTQVdZY1Jz?=
 =?utf-8?B?NzNsNXBibU1rSGlmdi9neWU5UElGclZpeG9tN1lpSVVSdW1kbmRsaGw0cWQ1?=
 =?utf-8?B?RHphYnkvYzZMWWxyUUxhdkwrckFjZC8rUW04RWxmWktTWmNtbXZBb3haTkZu?=
 =?utf-8?B?SWRvbVdVOTN5ZzRST1E4RDdlcXhxRVF4NWlGdlBNVGNCNXJDRjVvQVMzWlYv?=
 =?utf-8?B?VGJWaDYzR1JLc2pwUURDK0dGZ2RsRkVWUlY2UHppYWpyQlM4eDBhZHFJUzZQ?=
 =?utf-8?B?QWRRbGVuWFRpakZGUzNBRlhOSFcxVmxiNDFmZW5zVFdzeXZMNW1YRlFxL3Fu?=
 =?utf-8?B?YWJLZ2dJUUlncFU4SXIwekN3Tnd1VE1WSEo2bU5RSkxPckZjR3dNWlQ4QkFm?=
 =?utf-8?B?eGUyTXdCWGI4WGtwcW16OVFtbXc5UDByMGVjYnhnK1FFYkI4VTlMaHlWV2Jn?=
 =?utf-8?B?NFlqVXpHQ1lHSTgrTWRUdGlaL3E3aFY5ZjEvVzRqbk1mSHBTazBNWEFuZnFS?=
 =?utf-8?B?NndER1RZVXBFL0xoY3B0Q2hraHdmNHhNelJ3OXlzVnYwcGZBN1Q2OFdCb1du?=
 =?utf-8?B?Rm1xTlpUMnF0U1JlYUFCeXdPSThLQmE5RmY3OUlYcklPZkFTM09HOU5RMlBa?=
 =?utf-8?B?ZXpkVVpWcnNFd1o4d0gyTGsyb29PQ3RNVWdJOWRoUktOYk90aVRjanNja3Zh?=
 =?utf-8?B?VC9tOGM1cnNRckZsTE90OVhqT3FtVURvalp4Z0JUbjFqMVROZXZjazlrTDBK?=
 =?utf-8?B?MVByQWVJV0Y0Tm14YzlBbFBPVzhRR3ZCL20rcS9CaUJyT0N3MDZXbklIam4z?=
 =?utf-8?B?ZjFnYzBUemRFOHlvcmZyUnBwbklCNUlTMjc4MXhOazFLaktkUittbjNVVkZS?=
 =?utf-8?B?NXBhd0ZLM2F3T2ZCcVNBdmlHUUNpaDAxQzlzV2VCZDFaelU4aTdXc1lQRlNa?=
 =?utf-8?B?c2F1bFdUcnN4Q0JhbEUxampxQ2N2UWd1RzVRYk1ubHlHUDVhR3NTZHdPNTRX?=
 =?utf-8?B?TzNjNXMza3Q4aEI1ZUJmdTJsQTJQWXFEa29GUXROdVl1UDlQbUpmSUdZRnRW?=
 =?utf-8?B?cFBQa1BGcWFtd0xpaGZRUWVhUFhIT0xvU2Z4UkJuQUFXVUhVTmhaVTZYOW1x?=
 =?utf-8?B?RTJCdHI3LzR3UjU1aFZWY3orZjZsUFkzNWpkZUw3dXA4Yy9RTVo4N0krSzl1?=
 =?utf-8?B?QzhNOTd2QStjaklsQ2VZK1doaDg5UzRkclorV2xLbG85S1cxR3RoT1BZR2lY?=
 =?utf-8?B?NkYyQndOUm5TRFlZd2hxZ2daTUZWRDhjRno4bTFEMXEweGVEZENTU2VHQWl3?=
 =?utf-8?B?TllONVFneUZWdzkrZFdDR0YxRlNZZVdlTDJudUNpTGg5bXc1T3J1YVZuMDRs?=
 =?utf-8?B?Mi8zSzgxT1lldElLdzB2eEQ2M3I0UDVlejJ0c294WW5lVlcvRmtpbW9nZUxV?=
 =?utf-8?B?S1RNa1J0Y0RRVkpMNlJrV240eVNoMHhuMFVZYktlV1dlWU5lZ051V2dUcmFy?=
 =?utf-8?B?bnM5MExNeUNwRVJMMnBlazBudE4raUhXcnZVOVp0c2Y3M3VpOW5VSmFqZmZo?=
 =?utf-8?B?UURTUFRwL2tSVFRiZjk0VURFb3F2RUNIaFJIMDZEMG1BbjFJaHZ0OVpjbjNT?=
 =?utf-8?B?TDRWR0VaaXlKdnVlVTl1aTRNeDRZb3pBY2tqZDFxMFpzVUJLZW5IL0NwamFa?=
 =?utf-8?B?elZwVTNUM1ZVdnQ2U3dvc3RVcEo4MG4zS3hjZ2w2cGhSZ0hTcUpMbjhpQ3dq?=
 =?utf-8?B?Z00yVHlqd3lKa25GUnl1dG9iMkU4dDdHeHFXTTFyTklJYlp0czBiSlpxN0ZV?=
 =?utf-8?Q?F6vIeoSzIwCgMkC0=3D?=
X-Exchange-RoutingPolicyChecked: TcK7jzU5dkTGf+Zx592deD/mkvR8NH98E604OpAgTdugrPuR3f2aBZPygZ1P5gnm6BWMcMORModPJFruWoM0K04eRtPd0j97KdnTmx6l/QDRFguaO7bcX4JAfM0kyztTfshHhT/cVLdMWthuGXSwHDNd7oScRqWxDnFAz5sO/evuY/zzJI6ema/nELCfHw/sb5PvQKwVsVR3c769eM+ekfouRqWBdDWyOKzc+OpBMb2RST6ZvH+/9XQhbbz7HuenPUZAT2QxXx0vqQFcefdV8s/WykLeXQsD+8NIHxTdwcRGJGafTSChNGR7bbGispCjMAgz2kwlqf85m8p7ox5W+w==
X-MS-Exchange-CrossTenant-Network-Message-Id: b856e7ea-cf86-4206-d42a-08df57c7eb4b
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 20:47:06.9306 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OsRvHzvNbYqMP2604wwqHa/p4s/2Wg5Mg8qbLZSOUQggazOOMiZpE1cJmD+5to/46FLwu/ID7kSvaEjQ/Ac89g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB6000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 01:10:59PM -0800, Bagus Hanindhito wrote:
> Hi Matt,
> 
> Thank you for the review, and for the Reviewed-by on patch 2.
> 
> On Wed, Dec 09, 2026 at 08:15:09PM -0800, Matthew Brost wrote:
> > On Tue, Dec 08, 2026 at 07:55:24PM +0000, Bagus Hanindhito via B4 Relay wrote:
> 
> [commit message and diff trimmed]
> 
> > I'm little confused by the problem here.
> >
> > Xe set dma-segment size here:
> >
> >  677 static int xe_set_dma_info(struct xe_device *xe)
> >  678 {
> >  679         unsigned int mask_size = xe->info.dma_mask_size;
> >  680         int err;
> >  681
> >  682         dma_set_max_seg_size(xe->drm.dev, xe_sg_segment_size(xe->drm.dev));
> 
> Yes, and that part works: dma_set_max_seg_size() stores the value in
> dev->dma_parms->max_segment_size, and dma_get_max_seg_size() reads it
> back (include/linux/dma-mapping.h). On this machine it is 0x7ffff000
> for both GPUs.
> 
> > And drm_prime_pages_to_sg should fish out this value, right?
> >
> [...]
> >  861         if (dev)
> >  862                 max_segment = dma_max_mapping_size(drm_dev_dma_dev(dev));
> >  863         if (max_segment == 0)
> >  864                 max_segment = UINT_MAX;
> >  865         err = sg_alloc_table_from_pages_segment(sg, pages, nr_pages, 0,
> >  866                                                 (unsigned long)nr_pages << PAGE_SHIFT,
> >  867                                                 max_segment, GFP_KERNEL);
> [...]
> >
> > i.e., after Xe calls dma_set_max_seg_size, shouldn't
> > dma_max_mapping_size return the same value as xe_sg_segment_size?
> 
> Good question. The short answer is no: they are two separate limits,
> and drm_prime_pages_to_sg() only looks at the one that xe does not
> set.
> 
> dma_max_mapping_size() never looks at dma_parms. It asks the DMA
> backend instead (kernel/dma/mapping.c):
> 
>         if (dma_map_direct(dev, ops))
>                 size = dma_direct_max_mapping_size(dev);
>         else if (use_dma_iommu(dev))
>                 size = iommu_dma_max_mapping_size(dev);
> 
> This is the largest single mapping the backend can handle. In the
> direct and IOMMU backends it is only limited when swiotlb bounce
> buffering is involved: iommu_dma_max_mapping_size() returns SIZE_MAX
> unless the device is untrusted, and dma_direct_max_mapping_size()
> returns SIZE_MAX unless swiotlb bounces for the device.
> 
> On this machine, the IOMMU is in DMA translation mode and both GPUs
> are trusted, so dma_max_mapping_size() returns SIZE_MAX. At line 865,
> that is passed to sg_alloc_table_from_pages_segment(), whose
> max_segment argument is an unsigned int. That truncates it to
> UINT_MAX, and sg_alloc_append_table_from_pages() aligns it down to
> 0xfffff000. So a single segment can be up to 4 GiB - 4 KiB long.
> 
> I also checked this on the running kernel. A bpftrace probe on
> dma_max_mapping_size() shows both values for the same device: it
> returns SIZE_MAX, while dma_parms->max_segment_size is 0x7ffff000. The
> result is the same for both GPUs.
> 
> xe_sg_segment_size() itself shows that the two limits differ. It
> starts from min(UINT_MAX, dma_max_mapping_size(dev)) and then halves
> the result, to 0x7ffff000 here. The comment in xe_bo.h gives the
> reason: the padding in iommu_dma_map_sg() can overflow sg->length. xe
> passes that halved value to dma_set_max_seg_size() at line 682 above,
> but drm_prime_pages_to_sg() never reads it. So the TT dma-buf export
> path does not get the cap that xe applies to its own TT sg tables.
> 
> Why the size matters: iommu_dma_map_sg() makes sure that no segment
> crosses the importer's segment boundary, which is 4 GiB here (the PCI
> default). When a segment would cross it, the IOVA of that segment is
> moved up to the boundary, and the gap is added to the previous
> segment's 32-bit sg->length. With segments of up to 2 GiB - 4 KiB, a
> segment plus its padding stays below 4 GiB. With segments close to
> 4 GiB, the sum can overflow.
> 
> Two more details:
> 
> - The limit has to come from the importer. drm_prime_pages_to_sg()
>   takes it from the exporter's device, drm_dev_dma_dev(obj->dev), but
>   the table is mapped with dma_map_sgtable(attach->dev, ...), and the
>   padding follows the importer's dma_get_seg_boundary(). That is why
>   the patch uses xe_sg_segment_size(attach->dev). With the two B70s
>   here, both devices give the same value, so either would work on this
>   machine, but they need not be the same in general.
> 
> - The IOMMU code does not fix this later. iommu_dma_map_sg() does
>   consult max_segment_size, in __finalise_sg(): it checks the limit
>   before merging segments. But it has no step that splits a segment
>   that is already too long. And the overflow happens before that, in
>   the padding loop, where the overflows_type() and check_add_overflow()
>   checks added by 1c8f6308e557 catch it.
> 
> These are the symptoms we saw in issue 9944 without the patch:
> 
> - On 6.17 (without 1c8f6308e557), the hung process was in
>   xe_vm_bind_ioctl -> ... -> xe_dma_buf_map -> iommu_dma_map_sg ->
>   intel_iommu_map_pages, and the log was flooded with "DMA PTE ...
>   already set" warnings.
> 
> - On drm-tip, the process was killed after 56 minutes. A stack sample
>   showed VM_BIND in xe_dma_buf_map(), building the sg table in
>   drm_prime_pages_to_sg().
> 
> With the patches applied, the same tests pass (patch 1 on 6.17,
> patches 1 and 2 on drm-tip).
> 
> One change for v2: I will round the limit down to a multiple of 2 MiB.
> Sashiko pointed out a side effect of the v1 cap of 0x7ffff000, and I
> was able to confirm it:
> 
> - The v1 cap can cause padding at a 4 GiB boundary that is not a
>   multiple of 2 MiB. That padding shifts the DMA address relative to
>   the offset in the BO, modulo 2 MiB.
> 
> - For a BO bound at a 2 MiB-aligned GPU VA, the shifted ranges cannot
>   use 2 MiB GPU pages, because xe_pt_hugepte_possible() needs the DMA
>   address to be aligned where the VA is.
> 
> To check this, I traced the sg tables returned by xe_dma_buf_map() in
> two tests on the second GPU: a probe that maps a 12 GiB host USM buffer
> (run three times), and a copy test that copies 4 GiB + 4 MiB, 8 GiB and
> 12 GiB between host USM buffers and a device buffer:
> 
> - With v1, in one of the three 12 GiB probe runs, there was 8 KiB of
>   padding after two consecutive 0x7ffff000 segments, and the last
>   5.04 GiB of that buffer was shifted.
> 
> - With v2, TT input segments are capped at 0x7fe00000 on these GPUs. I
>   checked all 12 traced tables of 4 GiB or more from the two tests. In
>   every one of them, the DMA address minus the BO offset stayed
>   constant modulo 2 MiB.
> 
> - The copy test passes at all three sizes with both versions.
> 
> In v2 I will also add the dma_max_mapping_size() versus
> max_segment_size explanation to the commit message of patch 1, and
> carry your Reviewed-by on patch 2.
> 
> Thanks again,

Ack. Thanks for the explaination.

Matt

> Bagus
> 
> On Wed, Dec 9, 2026 at 8:15 PM Matthew Brost <matthew.brost@intel.com> wrote:
> >
> > On Tue, Dec 08, 2026 at 07:55:24PM +0000, Bagus Hanindhito via B4 Relay wrote:
> > > From: Bagus Hanindhito <hanindhito@bagus.my.id>
> > >
> > > xe_dma_buf_map() builds the sg table of a BO in XE_PL_TT with
> > > drm_prime_pages_to_sg(), which merges physically contiguous pages into
> > > segments of up to UINT_MAX & PAGE_MASK bytes. When the importer is
> > > behind an IOMMU, iommu_dma_map_sg() pads segments so that none of them
> > > crosses the importer's DMA segment boundary (4 GiB for PCI devices) and
> > > adds the padding to the length of the previous segment. With segments
> > > larger than 2 GiB this overflows the 32-bit sg->length.
> > >
> > > Without commit 1c8f6308e557 ("iommu/dma: Catch scatterlist length
> > > overflows") the length wraps, iommu_map_sg() maps less than the
> > > allocated IOVA range and the error path frees the IOVA range without
> > > unmapping it. Every retry of the mapping then logs
> > > "DMAR: ERROR: DMA PTE for vPFN 0x... already set" once per page. With
> > > that commit the mapping fails with -EINVAL. Either way a second GPU
> > > cannot import the BO.
> > >
> > > This is the overflow that xe_sg_segment_size() already avoids for the
> > > sg tables of xe's own TT mappings. Build the dma-buf sg table with
> > > sg_alloc_table_from_pages_segment() and the segment size limit of the
> > > importing device.
> > >
> > > Seen with two Arc Pro B70 GPUs and the Intel IOMMU in DMA translation
> > > mode: an 8 GiB host USM allocation in a Level Zero context spanning both
> > > GPUs, used from the second GPU, made VM_BIND on that GPU fail. With this
> > > patch, host buffers of 4 GiB + 4 MiB, 8 GiB and 12 GiB copy correctly to
> > > and from the second GPU, with no DMAR errors.
> > >
> > > Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
> > > Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9944
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Bagus Hanindhito <hanindhito@bagus.my.id>
> >
> > I'm little confused by the problem here.
> >
> > Xe set dma-segment size here:
> >
> >  677 static int xe_set_dma_info(struct xe_device *xe)
> >  678 {
> >  679         unsigned int mask_size = xe->info.dma_mask_size;
> >  680         int err;
> >  681
> >  682         dma_set_max_seg_size(xe->drm.dev, xe_sg_segment_size(xe->drm.dev));
> >  683
> >  684         err = dma_set_mask(xe->drm.dev, DMA_BIT_MASK(mask_size));
> >  685         if (err)
> >  686                 goto mask_err;
> >  687
> >  688         err = dma_set_coherent_mask(xe->drm.dev, DMA_BIT_MASK(mask_size));
> >  689         if (err)
> >  690                 goto mask_err;
> >  691
> >  692         return 0;
> >  693
> >  694 mask_err:
> >  695         drm_err(&xe->drm, "Can't set DMA mask/consistent mask (%d)\n", err);
> >  696         return err;
> >  697 }
> >
> > And drm_prime_pages_to_sg should fish out this value, right?
> >
> >  850 struct sg_table *drm_prime_pages_to_sg(struct drm_device *dev,
> >  851                                        struct page **pages, unsigned int nr_pages)
> >  852 {
> >  853         struct sg_table *sg;
> >  854         size_t max_segment = 0;
> >  855         int err;
> >  856
> >  857         sg = kmalloc_obj(struct sg_table);
> >  858         if (!sg)
> >  859                 return ERR_PTR(-ENOMEM);
> >  860
> >  861         if (dev)
> >  862                 max_segment = dma_max_mapping_size(drm_dev_dma_dev(dev));
> >  863         if (max_segment == 0)
> >  864                 max_segment = UINT_MAX;
> >  865         err = sg_alloc_table_from_pages_segment(sg, pages, nr_pages, 0,
> >  866                                                 (unsigned long)nr_pages << PAGE_SHIFT,
> >  867                                                 max_segment, GFP_KERNEL);
> >  868         if (err) {
> >  869                 kfree(sg);
> >  870                 sg = ERR_PTR(err);
> >  871         }
> >  872         return sg;
> >  873 }
> >  874 EXPORT_SYMBOL(drm_prime_pages_to_sg);
> >
> > i.e., after Xe calls dma_set_max_seg_size, shouldn't
> > dma_max_mapping_size return the same value as xe_sg_segment_size?
> >
> > Matt
> >
> > > ---
> > >  drivers/gpu/drm/xe/xe_dma_buf.c | 24 +++++++++++++++++++-----
> > >  1 file changed, 19 insertions(+), 5 deletions(-)
> > >
> > > diff --git a/drivers/gpu/drm/xe/xe_dma_buf.c b/drivers/gpu/drm/xe/xe_dma_buf.c
> > > index 90c9b90de..1339b0b48 100644
> > > --- a/drivers/gpu/drm/xe/xe_dma_buf.c
> > > +++ b/drivers/gpu/drm/xe/xe_dma_buf.c
> > > @@ -138,11 +138,25 @@ static struct sg_table *xe_dma_buf_map(struct dma_buf_attachment *attach,
> > >
> > >       switch (bo->ttm.resource->mem_type) {
> > >       case XE_PL_TT:
> > > -             sgt = drm_prime_pages_to_sg(obj->dev,
> > > -                                         bo->ttm.ttm->pages,
> > > -                                         obj->size >> PAGE_SHIFT);
> > > -             if (IS_ERR(sgt))
> > > -                     return sgt;
> > > +             sgt = kmalloc_obj(*sgt);
> > > +             if (!sgt)
> > > +                     return ERR_PTR(-ENOMEM);
> > > +
> > > +             /*
> > > +              * Limit the segment size for the importer: iommu_dma_map_sg()
> > > +              * pads segments so that none of them crosses the importer's DMA
> > > +              * segment boundary, and the padding of a segment close to 4 GiB
> > > +              * overflows sg->length. See xe_sg_segment_size().
> > > +              */
> > > +             r = sg_alloc_table_from_pages_segment(sgt, bo->ttm.ttm->pages,
> > > +                                                   obj->size >> PAGE_SHIFT, 0,
> > > +                                                   obj->size,
> > > +                                                   xe_sg_segment_size(attach->dev),
> > > +                                                   GFP_KERNEL);
> > > +             if (r) {
> > > +                     kfree(sgt);
> > > +                     return ERR_PTR(r);
> > > +             }
> > >
> > >               if (dma_map_sgtable(attach->dev, sgt, dir,
> > >                                   DMA_ATTR_SKIP_CPU_SYNC))
> > >
> > > --
> > > 2.51.0
> > >
> > >
> 
> 
> 
> --
> Bagus sent from mobile; apologize for brevity.

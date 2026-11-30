Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6D3B606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 23:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eiglYwKR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3771010E295;
	Mon, 30 Nov 2026 23:27:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C8D210E295;
 Mon, 30 Nov 2026 23:27:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796081254; x=1827617254;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=lEF/X5VrXhFZ9JkrALrf+Da9Wug1y7Df+9Ww84oY548=;
 b=eiglYwKRjVloQh9oed7uyF07xdrIYGMMtcH3DkGiXGRGQ/bJtb5M3oLf
 f4ga6zwmyddBE+PIZSAvnojdJMZUhyHJX7Zk9eL491irPIYBDqZ7yEdo+
 aOTb1UorerDFG/P2O9z4Y9z/pDYeaD2i4r3S0M21UskUehLd2BwGJe+Se
 b7CHqPDi43dWaiddwVa7Ij46b9h/SNU1iJuPQupS71RU6nwF/QkkxWDNM
 IUT1e8OCaJSWqnSKqAHb6dP7I9MD1Shrz2XE2c8Y8ur9ShsF7coWDC4PX
 Ek3fVsvPCNINLfWzrON5HbqfJYmDOAdOJF+97z6afqhNlsv+ppXDs1EnV A==;
X-CSE-ConnectionGUID: xT6XSKDGTIGay5ts/SP3Zg==
X-CSE-MsgGUID: 7Zm8DKPMQqWjkBtzTH+D4A==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="5032362"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="5032362"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 15:27:33 -0800
X-CSE-ConnectionGUID: BRvMUeu/SISzDVjrm9rdUw==
X-CSE-MsgGUID: 1XjbKoKAS9qgTnsZQgxJhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="14729899"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 15:27:32 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 15:27:31 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 15:27:31 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.36) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 15:27:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=szc+jkoy77lvrRpzgQKfyyCraFZnGKg/XlwZlQ6F7H09KRvt+C1BHPidKmIYPCi9hMK1qQAko3ltLRig42O0Pq4aa0LZooidroVqAaNPDTg80BDBLlwCHfQIUCpqemKI75pDD66LKeUldAb7w1JeWb041YP8DGFuVcLfDoP643ytZqL5rCkZqMJ9J7fCdHO1zasniEvprPLFzMcSKGtN6Dsvn/Y7E8lFG3F8eywE8o8oZLkF43TcDllflFVt5334lqKv+iJB4sqaq6Ahq7CLiEasDuAqc1mBpX3KMiclexla30aGych1lmwoywIMde7+n5H375oc+d7WPYv822o6HQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lEF/X5VrXhFZ9JkrALrf+Da9Wug1y7Df+9Ww84oY548=;
 b=DLGMdgLHX9GPGKAPzjIAU3XzNLuUeMeMftguqAPoqZmbHK43RoU4Kgz+GE2vmY84pDw36/XrFeURfCkwWteY0gDFqhfce6ajKqHupUjGIopVir33vRvBe6TLrDHSdGTFzf2fonexGp3+GSnBvyUYG18IsU879izOwGGrB7m7XmFJrMf7gktvoMVcdlPCyTY5XVel4iWBEF3s8jnVh1jXA9NK8ykhpIYJBjWONAo0llhVl1Qj7lkFn/slo/o5qVuu2V3SPrjii0xMfZLd/zNKAPnO507IHpo3ewfwZyr+IVKjbImrLPKCyZjNyQ2P5wiv/hy7D0XBFsLVvQ4r4QtoTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MW3PR11MB4684.namprd11.prod.outlook.com (2603:10b6:303:5d::14)
 by DS6PR11MB213113.namprd11.prod.outlook.com (2603:10b6:8:4c4::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 23:27:29 +0000
Received: from MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315]) by MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315%7]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 23:27:29 +0000
Date: Mon, 30 Nov 2026 15:27:26 -0800
From: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
To: Matthew Brost <matthew.brost@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 Carlos Santa <carlos.santa@intel.com>, Ryan Neph <ryanneph@google.com>,
 Christian Koenig <christian.koenig@amd.com>, Huang Rui <ray.huang@amd.com>,
 Matthew Auld <matthew.auld@intel.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, <linux-kernel@vger.kernel.org>, Thomas
 =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>
Subject: Re: [PATCH v3 20/33] drm/xe: Add a page defragmentation worker
Message-ID: <aw4GXskaIqk4MkUU@nvishwa1-desk>
References: <20260711025619.2540575-1-matthew.brost@intel.com>
 <20260711025619.2540575-21-matthew.brost@intel.com>
 <au621A_K50hsPxnv@nvishwa1-desk>
 <awXdUTLvmVL1p6DE@gsse-cloud1.jf.intel.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <awXdUTLvmVL1p6DE@gsse-cloud1.jf.intel.com>
X-ClientProxiedBy: SJ0PR13CA0153.namprd13.prod.outlook.com
 (2603:10b6:a03:2c7::8) To MW3PR11MB4684.namprd11.prod.outlook.com
 (2603:10b6:303:5d::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PR11MB4684:EE_|DS6PR11MB213113:EE_
X-MS-Office365-Filtering-Correlation-Id: 35812aba-0c89-4b72-088c-08df4f397ff5
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|7416014|376014|23010399003|10067099003|56012099006|11063799006|5023799004|261021121427099003|261009223027099003|261026121527099003|261026140227099003|261022075727099003|261022105027099003|261009221227099003|261028144727099003|261102123227099003|261021123027099003|18002099003|22082099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: gCL+VpE6QLStOwJu5yAnp6YSfv94fKoWiQ/Yqh7jy0zSvcuFzfDWIB1s2dvYlw3aJxachRDBufMU/Bd2HhA4mc/cE1XGnZE+hbBGR/JHtcR+LVoOILTMk+riwDGuv/7T2mC+BMMR3QP3cs0IwMEkUhYrWybjMr/OeuPFhi6AbmOE69HLA2Apr6eyvmJxhIEvtj5jEHCZv4m6F6jzb5adxiYNA/K3CzqMAveneSXsuE8mJ0aSrFB5sL6/kBgIuXJ47TJYjKnDOKg1DDJ5mMwH5WLXlbgpyBXLll+rDD7Luz6ot0TDS6o8J7xHmXUSrUK99kmrp1YhUGwjp4Veqbg5JrlOmIELI7z8QuZg2A1Xz0kz7eXmJA6lKnzwkA95BbWqVESmB9jHBJ6Q163+NhGiQuj+kxoA5orbF/be29qXb71KiHFnDo1XUfxH38uEMNBKqMbBFwj3U3lbR4evsjXme5p8tGhYsJf8OVSA2CYWV9jFCM+P0EE2AD51TlMY2bmrZ7wXxJSm58zFppO3gME1wDzV2rL6X0UXW3G8ZgQuO16nGm6919lMQYJdtHTgsQ+Dj5QVI/e8M17Ol2EUdaL102ag+eqr0H+Ikoso6mMG7BwM5baM249/dEuBKmn+2fm3PvHxcAerlmruv4y7v/ZPmmjS5Ssg3iepVmetNhY7D6I=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW3PR11MB4684.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(7416014)(376014)(23010399003)(10067099003)(56012099006)(11063799006)(5023799004)(261021121427099003)(261009223027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(261009221227099003)(261028144727099003)(261102123227099003)(261021123027099003)(18002099003)(22082099003)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aFBJZnZkMEQ4d3JZbWxQUk0vR1ppaXFEZXNxUWpjaTJMOUsrcVUxcTY3Q0ZQ?=
 =?utf-8?B?S21UMGtuM0plc3hwbGlvNW9ydzcwZThablVTaGQ0QlZtZldlUEM0b0gwZUt2?=
 =?utf-8?B?NlBKbitQdHAyQ3NNbm11WDZkRHN4c2xEbHlnWFRZSFR6Y0I5ME5oK1IzUDI0?=
 =?utf-8?B?VmZtdnJBZkhUTE0wbndYclZEL3k1SU1lanNKeCtUOS83QnpnaERXR1Z6WkZm?=
 =?utf-8?B?Ujh5YTRWQjNkQ0hQcVhsWUFFSzlnc3ZUWlhQbENLZlROZUw1a2hETkpZRHVG?=
 =?utf-8?B?Q2d1MTFNbTAzYzlHTEkrZHZCYmljY0Ztbmc2Q3Z2ODVtRzJZUlhBRXRnWi9k?=
 =?utf-8?B?S3UzM0wzcmFzOEUxd3hCQXJYVHVNWHczeE9YaFNmWGZDQnQ0SUc3VTFWS3h1?=
 =?utf-8?B?VXYxWmJhWkJoQmgrSG5WTS94TUVkT2ZoU3NHVklMdkl4MnBoUTQzUTJpS21H?=
 =?utf-8?B?dlkwQ1FJMU9EdTk3Y2FWZnQyZUJIeUxueWltQ2xqWTZiMjZNTnVjNXk5UVpU?=
 =?utf-8?B?WHRyN004TnloMk1aR2liS1pQMlhzTWFmbytXV2JVYkdHMVg3aVJ0NGpORHdz?=
 =?utf-8?B?UXdvTmlwNHBPTjJUekpPWHRLUzNsMTc0cGNEQ1IrZmxlZjNpWDUxQ1JxYnVN?=
 =?utf-8?B?T01yYjRsTnZQNjFCNTltRmcwSm9HdEZrM3JVbExqL1lWM29WL3VJV2dwVDA2?=
 =?utf-8?B?VGgyS3N6NURPbWNJZktBRWhWMFVSVnBmL25sM3RQYTZRMHpNb3FuWDFPYUc2?=
 =?utf-8?B?Y0VFOGpNYnYxUEVteStZKzFCZXhwWVZ3QmRNN1JGWEY5SmlaNC9GTm1tWTJr?=
 =?utf-8?B?WURDOFdVSEZ4K05vOW5oRk9vR2lYNU9NVW9nOVI1T3dlWmJhVWVoaTBwaHZq?=
 =?utf-8?B?RklkUVMvQjQwRm9iU0lJKzJvdWpRVzM4Z0ZjbnVmbERFZzkrb1MwSWpJN1NH?=
 =?utf-8?B?ckRHRjl2MWZuTGlzdlJRYzcvR3U5S1hWOTFUVnNnUHk3UDNjVDdCWkFxN05S?=
 =?utf-8?B?d09EcXhlYTVnMTYrTHQxMmpBcUEvYkpYRjZ0OExXL3FWaGhrQW9yMlczdFFk?=
 =?utf-8?B?NG9EOXdNZXZQRHF5RDV1K1VIdWhSUzlGWE9kKzg1bWdPTUZZVXFNZndwRFlI?=
 =?utf-8?B?Mm53L1NrMlJhelRTOWNMS1RsZ3AxZW84SlpSVk05NHl5WlFNM0doZ2xQQ3Vy?=
 =?utf-8?B?V3I5b2R1TE51bW9UbEF6YkFzN2xMdGJWTGx5ZE45eVpTWDNRbDZOU1FYQm8v?=
 =?utf-8?B?a3ZJWGVpOVUzUnNvRkpmWFBXaElYSlZ3cEh1cWxlZGZqWjhxMXZSYUVsMmlx?=
 =?utf-8?B?d1lWMFRmU1NFalZ2TmJSRkhicHRGRk5Sbkh2dVRsUkM2THNFZEkwTmhiblB3?=
 =?utf-8?B?bFBMbEFLNmg2YUxWb2l5RnNLK2VFOFJ2Rmk0SmJ4Zlg4c29aN2hNWGRqbkZK?=
 =?utf-8?B?alo0ZW1sTisvL3M0Z3hORkVjc0RTN29uL2pRL3dmRXRsT3Joa0dyRVp2WVdU?=
 =?utf-8?B?RTA4YjgwbFA1QkErZ1k3ZjBBRVg4NEhBV0JVZG9MOFRRaUlnT1plY2lrL1hX?=
 =?utf-8?B?R1F1T1kyWVR2RWh1VlkyZVRGb29pSFVpUUZBSTdwL29ub3lRYTJITHZtNHA5?=
 =?utf-8?B?N3VNbUd4VGdBVkw1Z0Z4QXM0aTd5UGpUVENqa283Q2lrQ1hSR3JXSDdpU0F2?=
 =?utf-8?B?cXg4YklzODVsejhwMkhUMGZQU0Y0RjBSR0pWWm9ZeVJCYnhjVE9QbWkyZm9C?=
 =?utf-8?B?NFpwb09sWVpQRHlWVXZlYnZMU1NvdnMwRzZpYWt1YmN6aXUwdCt4clo3U2Zn?=
 =?utf-8?B?Z24vQ2dROU9sMnZ3c3NtNkRuVWU1eU8rdFlQMiswNjhRNlBPUmhyY0ZjTmU4?=
 =?utf-8?B?Wk1GN09jczA1QTFybEpoeE5hVDJHeElZRFh5a0N4TjQ5bGtaWmJFbVFhbmQ5?=
 =?utf-8?B?bUNGK0YwY3YvTUxKVi9iWS85UTdCeWIzYkVRV1Q1ZUliSEdGSFh1cVN2TGV6?=
 =?utf-8?B?Qkx1L0V1OERKbkZuamJ2eXlWTW5SQ1RCSFp6d2VuSjBJVzA3QnNvS296WmFq?=
 =?utf-8?B?dEg2b25pZ3VkVkJ2YXV4ekRhNW1CMDVuUHNKb3M3QlFyWXUxR2JUQWx0Lyts?=
 =?utf-8?B?M28zaHhQVXNpais1UTJmVlZGVXNwdWR4KytPcTltaEpnNkphZGNwV1JXZ3lK?=
 =?utf-8?B?WnplSWhUcUtWd1p3NzlSMXpTQ1VSQTAxdTlQcko2eUM3T3BkdGUrTUFKM1NS?=
 =?utf-8?B?VE50MzZTRHppdklJV09SaVZHWnMzM2J6cytTRjN4eitOVTlrWGxldkVNbkVs?=
 =?utf-8?B?bU1pV1RZZWxsY0tRSUhEMkpnd0x5TFNrLzBJRWlEVTFlMk9kSTh3STFOdXlH?=
 =?utf-8?Q?hkq6kkQdSZSDcHjOZzEJO3X7jOPViDuSL1qIX?=
X-Exchange-RoutingPolicyChecked: BFgZUT7wzqthVddh104vdxz34yMNgdRzmUWumQutmNSLaxkuHusTDOzAosFLoHpyVWQE592RZ30EAyRy2we1SaJqwRZ8iSDzUyubE4r/YYRFTblTxDioioONpL9a1Xyg3SQomGMUIwgdmwVlEmspfh5GXIBYgKjtc7vgISBkDgd391/Lk/xSTjB308ZUmQO6q6ApFygRjzwVYuYsdKZziEjiedCPeH1pUdZsMURTMCPAnMMtcQdLJCL8H01nd3BQiFOQejwrxlvt4+wMdKVU4TTp1cmEHX8KuQ9WDo4Du8ImdNzX5R7stfBk/EbDCQCRYVhCqcKBOLQtl0YnHnfIiw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 35812aba-0c89-4b72-088c-08df4f397ff5
X-MS-Exchange-CrossTenant-AuthSource: MW3PR11MB4684.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 23:27:29.0244 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UErduXmC4vXFwaeH+lb+0a+K0FqyIxQRQrQSSjkBWKTtMduT+rYkM6jjNJbHIbsew4cQ5iA53A2U4LekNWEfPaxL8IwE/f6kKHZSOwSXIwHKJsbrqApfx5Pyl6Ya55Pu
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB213113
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

On Tue, Nov 24, 2026 at 10:54:09AM -0800, Matthew Brost wrote:
>On Fri, Nov 06, 2026 at 09:27:48PM -0800, Niranjana Vishwanathapura wrote:
>> On Fri, Jul 10, 2026 at 07:56:06PM -0700, Matthew Brost wrote:
>> > BOs whose backing TT pages were allocated below the device's beneficial
>> > order (tracked via the TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED tt page flag)
>> > are added to a per-device defrag list. Add a delayed worker that
>> > periodically walks this list and attempts to re-back each BO with
>> > beneficial-order pages, improving TLB efficiency for long-lived objects
>> > that were initially allocated under memory pressure.
>> >
>> > The worker is kicked when the list first transitions to non-empty and
>> > reschedules itself while work remains. On a failed pass it backs off
>> > exponentially (XE_BO_DEFRAG_INTERVAL_MS up to
>> > XE_BO_DEFRAG_INTERVAL_MAX_MS) and retries the whole list later; the
>> > interval is reset to the default on the next fresh enqueue. The worker
>> > stops scheduling once the list drains.
>> >
>> > A defrag move synchronously reallocates and re-copies a BO's backing
>> > store, which is not free. To avoid stalling concurrent active work when
>> > many BOs (or one very large BO) become eligible at once (e.g. after a
>> > burst of memory pressure, which would otherwise manifest as a large FPS
>> > drop while the worker churns through the whole list), cap the number of
>> > newly (re)allocated bytes processed per run to XE_BO_DEFRAG_SIZE_LIMIT
>> > and reschedule. Only the pages a move actually reallocates are charged -
>> > pages harvested (borrowed) from the old backing are free and do not count
>> > - so the budget tracks real defrag work and an object larger than the
>> > budget is upgraded in budget-sized slices across runs. This spreads the
>> > defrag effort over time, keeping it in the background and yielding to
>> > userspace progress.
>> >
>> > Defragmenting a BO forces a TTM move (ctx.defrag) that reallocates the
>> > backing at the beneficial order and relocates the contents on the GPU
>> > (see xe_bo_move()). The per-BO move is bounded by the run's remaining
>> > byte budget via ctx.defrag_bytes_remaining; the pool allocator reports
>> > how much it spent so the worker can charge it accurately. When
>> > beneficial-order pages cannot be obtained the new allocation is
>> > discharged during populate and the BO keeps its original backing, staying
>> > on the list for a later retry.
>> >
>> > Cc: Carlos Santa <carlos.santa@intel.com>
>> > Cc: Ryan Neph <ryanneph@google.com>
>> > Cc: Christian Koenig <christian.koenig@amd.com>
>> > Cc: Huang Rui <ray.huang@amd.com>
>> > Cc: Matthew Auld <matthew.auld@intel.com>
>> > Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
>> > Cc: Maxime Ripard <mripard@kernel.org>
>> > Cc: Thomas Zimmermann <tzimmermann@suse.de>
>> > Cc: David Airlie <airlied@gmail.com>
>> > Cc: Simona Vetter <simona@ffwll.ch>
>> > Cc: dri-devel@lists.freedesktop.org
>> > Cc: linux-kernel@vger.kernel.org
>> > Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
>> > Assisted-by: GitHub_Copilot:claude-opus-4.8
>> > Signed-off-by: Matthew Brost <matthew.brost@intel.com>
>> >
>> > ---
>> >
>> > v3:
>> > - Compute the needs-more state under the BO lock via an out-param
>> >   instead of re-reading bo->ttm.ttm after unlock (Sashiko)
>> > ---
>> > drivers/gpu/drm/xe/xe_bo.c           | 296 ++++++++++++++++++++++++++-
>> > drivers/gpu/drm/xe/xe_bo.h           |   1 +
>> > drivers/gpu/drm/xe/xe_device.c       |   9 +
>> > drivers/gpu/drm/xe/xe_device_types.h |  11 +
>> > 4 files changed, 313 insertions(+), 4 deletions(-)
>> >
>> > diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
>> > index 7f6ee9b8d12e..907cfa57481f 100644
>> > --- a/drivers/gpu/drm/xe/xe_bo.c
>> > +++ b/drivers/gpu/drm/xe/xe_bo.c
>> > @@ -31,6 +31,7 @@
>> > #include "xe_pat.h"
>> > #include "xe_pm.h"
>> > #include "xe_preempt_fence.h"
>> > +#include "xe_printk.h"
>> > #include "xe_pxp.h"
>> > #include "xe_res_cursor.h"
>> > #include "xe_shrinker.h"
>> > @@ -49,6 +50,35 @@
>> >  */
>> > #define XE_BO_DEFRAG_RECLAIM_BACKOFF_THRESHOLD	2
>> >
>> > +/*
>> > + * Maximum number of bytes of newly (re)allocated backing the defrag worker will
>> > + * produce in a single run before yielding and rescheduling itself.
>> > + *
>> > + * A defrag move synchronously reallocates and re-copies a BO's backing store,
>> > + * which is not free. If a large number of BOs (or one very large BO) become
>> > + * eligible at once (e.g. after a burst of memory pressure), processing them all
>> > + * in one worker run would hold things up for a long, unbounded stretch and can
>> > + * visibly starve concurrent active work (e.g. a large FPS drop). Instead, cap
>> > + * the bytes actually upgraded per run and requeue, spreading the defrag effort
>> > + * out over time so it stays in the background and yields to userspace progress.
>> > + * Only pages a move truly reallocates are charged; pages harvested from the old
>> > + * backing are free, so an object larger than the budget is upgraded in
>> > + * budget-sized slices across runs.
>> > + */
>> > +#define XE_BO_DEFRAG_SIZE_LIMIT			SZ_32M
>> > +
>> > +/* Default delay before (re)running the defrag worker, in milliseconds. */
>> > +#define XE_BO_DEFRAG_INTERVAL_MS		25
>> > +
>> > +/*
>> > + * Upper bound for the (exponentially backed off) defrag worker interval, in
>> > + * milliseconds, so repeated failures don't push the retry arbitrarily far out.
>> > + */
>> > +#define XE_BO_DEFRAG_INTERVAL_MAX_MS		15000	/* 15 seconds */
>> > +
>> > +static void xe_bo_defrag_worker(struct work_struct *w);
>> > +static void xe_place_from_ttm_type(u32 mem_type, struct ttm_place *place);
>> > +
>> > const char *const xe_mem_type_to_name[TTM_NUM_MEM_TYPES]  = {
>> > 	[XE_PL_SYSTEM] = "system",
>> > 	[XE_PL_TT] = "gtt",
>> > @@ -624,8 +654,10 @@ static int xe_ttm_tt_populate(struct ttm_device *ttm_dev, struct ttm_tt *tt,
>> > 	} else {
>> > 		struct xe_device *xe = ttm_to_xe_device(ttm_dev);
>> >
>> > -		if (atomic_read(&xe->mem.defrag.count) >=
>> > -		    XE_BO_DEFRAG_RECLAIM_BACKOFF_THRESHOLD)
>> > +		if (ctx->defrag)
>> > +			ctx->beneficial_reclaim_backoff = false;
>> > +		else if (atomic_read(&xe->mem.defrag.count) >=
>> > +			 XE_BO_DEFRAG_RECLAIM_BACKOFF_THRESHOLD)
>> > 			ctx->beneficial_reclaim_backoff = true;
>> >
>> > 		ttm_tt_clear_backed_up(tt);
>> > @@ -1047,18 +1079,54 @@ static int xe_ttm_bo_purge(struct ttm_buffer_object *ttm_bo, struct ttm_operatio
>> > 	return 0;
>> > }
>> >
>> > +static void xe_bo_defrag_fini(void *arg)
>> > +{
>> > +	struct xe_device *xe = arg;
>> > +
>> > +	disable_delayed_work_sync(&xe->mem.defrag.worker);
>> > +}
>> > +
>> > /**
>> >  * xe_bo_defrag_init_early() - Initialize the device defrag BO tracking
>> >  * @xe: The xe device
>> >  *
>> > - * Initialize the list, lock and count used to track BOs whose backing TT
>> > - * pages were allocated at a sub-optimal order.
>> > + * Initialize the list, lock, count and delayed worker used to track and
>> > + * defragment BOs whose backing TT pages were allocated at a sub-optimal order.
>> > + *
>> > + * The devm action that cancels the worker on teardown is registered separately
>> > + * by xe_bo_defrag_init(), which must run after the migrate contexts the
>> > + * worker depends on have been initialized.
>> >  */
>> > void xe_bo_defrag_init_early(struct xe_device *xe)
>> > {
>> > 	spin_lock_init(&xe->mem.defrag.lock);
>> > 	INIT_LIST_HEAD(&xe->mem.defrag.list);
>> > 	atomic_set(&xe->mem.defrag.count, 0);
>> > +	xe->mem.defrag.interval_ms = XE_BO_DEFRAG_INTERVAL_MS;
>> > +	INIT_DELAYED_WORK(&xe->mem.defrag.worker, xe_bo_defrag_worker);
>> > +}
>> > +
>> > +/**
>> > + * xe_bo_defrag_init() - Register defrag worker teardown
>> > + * @xe: The xe device
>> > + *
>> > + * Register the devm action that disables and drains the defrag worker on
>> > + * device teardown. This must be called after xe_migrate_init() so that, with
>> > + * devm's reverse-order cleanup, the worker is stopped before the migrate
>> > + * contexts it relies on (via xe_bo_defrag_one() -> ttm_bo_validate() ->
>> > + * xe_bo_move() -> xe_migrate_copy_defrag()) are torn down.
>> > + *
>> > + * Return: 0 on success, negative error code on failure.
>> > + */
>> > +int xe_bo_defrag_init(struct xe_device *xe)
>> > +{
>> > +	return devm_add_action_or_reset(xe->drm.dev, xe_bo_defrag_fini, xe);
>> > +}
>> > +
>> > +static void xe_bo_defrag_schedule(struct xe_device *xe)
>> > +{
>> > +	schedule_delayed_work(&xe->mem.defrag.worker,
>> > +			      msecs_to_jiffies(xe->mem.defrag.interval_ms));
>> > }
>> >
>> > static bool xe_bo_needs_defrag(struct xe_bo *bo)
>> > @@ -1079,16 +1147,24 @@ static bool xe_bo_needs_defrag(struct xe_bo *bo)
>> > static void xe_bo_defrag_add(struct xe_bo *bo)
>> > {
>> > 	struct xe_device *xe = xe_bo_device(bo);
>> > +	bool kick = false;
>> >
>> > 	xe_bo_assert_held(bo);
>> > 	xe_assert(xe, xe_bo_needs_defrag(bo));
>> >
>> > 	scoped_guard(spinlock, &xe->mem.defrag.lock) {
>> > 		if (list_empty(&bo->defrag_link)) {
>> > +			/* Kick the worker when the list transitions to non-empty. */
>> > +			kick = list_empty(&xe->mem.defrag.list);
>> > +			if (kick)
>> > +				xe->mem.defrag.interval_ms = XE_BO_DEFRAG_INTERVAL_MS;
>> > 			list_add_tail(&bo->defrag_link, &xe->mem.defrag.list);
>> > 			atomic_inc(&xe->mem.defrag.count);
>> > 		}
>> > 	}
>> > +
>> > +	if (kick)
>> > +		xe_bo_defrag_schedule(xe);
>> > }
>> >
>> > static void __xe_bo_defrag_remove(struct xe_bo *bo)
>> > @@ -1131,6 +1207,218 @@ static void xe_bo_defrag_update(struct xe_bo *bo)
>> > 		xe_bo_defrag_remove(bo);
>> > }
>> >
>> > +/*
>> > + * Attempt to defragment a single BO by forcing a move that reallocates its
>> > + * backing at the device's beneficial order. @budget bounds how many bytes of
>> > + * new pages the move may (re)allocate; the remainder of the object is completed
>> > + * by harvesting the old backing, and the BO stays flagged for a later pass. On
>> > + * return *@consumed holds the bytes actually (re)allocated (0 on failure or
>> > + * when nothing needed reallocating). *@needs_more is set to true when the move
>> > + * succeeded but the BO still has sub-beneficial backing (partial upgrade) and
>> > + * should be revisited; it is computed under the BO lock so the caller does not
>> > + * need to re-inspect bo->ttm.ttm after the lock is dropped. Returns 0 if the BO
>> > + * no longer needs to be tracked (either defragmented or no longer eligible), or
>> > + * a negative error code if the attempt should be retried later.
>> > + */
>> > +static int xe_bo_defrag_one(struct xe_device *xe, struct xe_bo *bo,
>> > +			    u64 budget, u64 *consumed, bool *needs_more)
>> > +{
>> > +	struct ttm_operation_ctx ctx = {
>> > +		.gfp_retry_mayfail = true,
>> > +		.defrag = true,
>> > +		.defrag_bytes_remaining = budget,
>> > +	};
>> > +	struct ttm_buffer_object *ttm_bo = &bo->ttm;
>> > +	struct ttm_placement placement;
>> > +	struct ttm_place place;
>> > +	int ret = 0;
>> > +
>> > +	*consumed = 0;
>> > +	*needs_more = false;
>> > +
>> > +	xe_bo_lock(bo, false);
>>
>> Assisted-by: LLM
>>
>
>Yes.
>
>> Instead of waiting for the lock here, would it be worth trylocking it
>> and upon failure move to next bo?
>>
>
>I don't think, this is background worker so really no downside of
>blocking behind foreground work with the lock.
>
>Also later in the series we pre-alloc pages outside of dma-resv and then
>just prune it in under dma-resv - a try lock would be quite weird as
>we'd have to throw away the memory we just tried hard to get.
>

Ok, yah, pre-alloc of pages later in the series is a strong reason
not to use try_lock here.

>> > +
>> > +	/* Re-check eligibility under the BO lock. */
>> > +	if (!xe_bo_needs_defrag(bo)) {
>> > +		xe_bo_defrag_remove(bo);
>> > +		goto unlock;
>> > +	}
>> > +
>> > +	xe_place_from_ttm_type(ttm_bo->resource->mem_type, &place);
>> > +	place.flags |= TTM_PL_FLAG_TEMPORARY;
>> > +	placement.num_placement = 1;
>> > +	placement.placement = &place;
>> > +
>> > +	/*
>> > +	 * On success the move reallocates the backing at beneficial order and
>> > +	 * drops the BO from the defrag list. On failure the BO keeps its
>> > +	 * original backing and stays on the list for a later retry.
>> > +	 */
>> > +	ret = ttm_bo_validate(ttm_bo, &placement, &ctx);
>> > +
>> > +	/*
>> > +	 * The pool allocator decremented defrag_bytes_remaining as it
>> > +	 * (re)allocated pages, so the unused budget tells us how much was spent.
>> > +	 * Only meaningful when the move succeeded. A successful move may spend
>> > +	 * nothing - e.g. when the object was already fully upgraded and every
>> > +	 * chunk is harvested (borrowed) from the old backing for free - so a
>> > +	 * zero spend is legitimate and must be charged as zero, not the whole
>> > +	 * budget.
>> > +	 */
>> > +	if (!ret) {
>> > +		s64 spent = (s64)budget - ctx.defrag_bytes_remaining;
>> > +
>> > +		*consumed = spent > 0 ? spent : 0;
>> > +	}
>> > +
>> > +	xe_dbg(xe, "Defrag attempt on BO size=%zu: ret=%pe consumed=%llu\n",
>> > +	       xe_bo_size(bo), ERR_PTR(ret), *consumed);
>> > +
>> > +	if (!ret && ttm_tt_is_beneficial_order_failed(bo->ttm.ttm))
>> > +		*needs_more = true;
>> > +
>> > +unlock:
>> > +	xe_bo_unlock(bo);
>> > +	return ret;
>> > +}
>> > +
>> > +static void xe_bo_defrag_worker(struct work_struct *w)
>> > +{
>> > +	struct delayed_work *dwork = to_delayed_work(w);
>> > +	struct xe_device *xe =
>> > +		container_of(dwork, struct xe_device, mem.defrag.worker);
>> > +	u64 defrag_bytes = 0;
>> > +	bool requeue = false;
>> > +	int idx;
>> > +
>> > +	if (!drm_dev_enter(&xe->drm, &idx))
>> > +		return;
>> > +
>> > +	if (!xe_pm_runtime_get_if_in_use(xe)) {
>> > +		/*
>> > +		 * The device is (runtime) suspending/suspended. Reschedule so
>> > +		 * the pass retries once it is active again: the enqueue-time
>> > +		 * kick in xe_bo_defrag_add() only fires on an empty->non-empty
>> > +		 * transition, so it will not re-arm the worker while the list
>> > +		 * is still non-empty. Requeue here to avoid stranding tracked
>> > +		 * BOs. The get attempt does not resume the device, so this is
>> > +		 * just a lightweight CPU-side timer while suspended.
>> > +		 */
>> > +		if (atomic_read(&xe->mem.defrag.count))
>> > +			xe_bo_defrag_schedule(xe);
>>
>> Instead of keep retrying with backoff during suspend, would be good to launch
>> this worker from the resume handler?
>>
>
>Yes. I actually made this change locally on my own before this
>suggestion.
>
>> > +		drm_dev_exit(idx);
>> > +		return;
>> > +	}
>> > +
>> > +	/*
>> > +	 * Process at most XE_BO_DEFRAG_SIZE_LIMIT bytes of newly (re)allocated
>> > +	 * backing per run rather than draining the whole list in one go. Only
>> > +	 * the pages a move actually reallocates are charged - pages harvested
>> > +	 * (borrowed) from the old backing are free and do not count - so the
>> > +	 * budget tracks real defrag work. A single object larger than the
>> > +	 * budget is upgraded in slices across successive runs. Each defrag is
>> > +	 * synchronous and relatively expensive, so bounding the work per run
>> > +	 * keeps the worker from monopolising resources and lets concurrent
>> > +	 * active work make progress; any remaining work is handled by a
>> > +	 * follow-up run scheduled below.
>> > +	 */
>> > +	while (defrag_bytes < XE_BO_DEFRAG_SIZE_LIMIT) {
>> > +		struct xe_bo *first, *bo;
>> > +		u64 consumed = 0;
>> > +		bool needs_more = false;
>> > +		int ret;
>> > +
>> > +		scoped_guard(spinlock, &xe->mem.defrag.lock) {
>> > +			bool again;
>> > +
>> > +			/* Progress, reset interval */
>> > +			if (defrag_bytes)
>> > +				xe->mem.defrag.interval_ms = XE_BO_DEFRAG_INTERVAL_MS;
>> > +
>> > +			do {
>> > +				first = list_first_entry_or_null(&xe->mem.defrag.list,
>> > +								 struct xe_bo,
>> > +								 defrag_link);
>> > +				bo = first ? xe_bo_get_unless_zero(first) : NULL;
>> > +				again = first && !bo;
>> > +				if (again) {
>> > +					list_del_init(&first->defrag_link);
>> > +					atomic_dec(&xe->mem.defrag.count);
>> > +				}
>> > +			} while (again);
>> > +		}
>> > +
>> > +		if (!bo)
>> > +			break;
>> > +
>> > +		/*
>> > +		 * Bound the per-BO move to the run's remaining byte budget. A
>> > +		 * large object is upgraded in budget-sized slices across runs;
>> > +		 * the slices already upgraded come back as free already-
>> > +		 * beneficial harvests, so each run only spends budget on new
>> > +		 * forward progress.
>> > +		 */
>> > +		ret = xe_bo_defrag_one(xe, bo, XE_BO_DEFRAG_SIZE_LIMIT - defrag_bytes,
>> > +				       &consumed, &needs_more);
>> > +		defrag_bytes += consumed;
>> > +
>> > +		if (ret || needs_more) {
>> > +			scoped_guard(spinlock, &xe->mem.defrag.lock) {
>> > +				if (ret)
>> > +					/*
>> > +					 * Abort the pass and retry the whole
>> > +					 * list later, backing off exponentially
>> > +					 * on every failure.
>> > +					 */
>> > +					xe->mem.defrag.interval_ms =
>> > +						min(xe->mem.defrag.interval_ms * 2,
>> > +						    (unsigned int)XE_BO_DEFRAG_INTERVAL_MAX_MS);
>> > +				else
>> > +					/* Progress, reset interval */
>> > +					xe->mem.defrag.interval_ms = XE_BO_DEFRAG_INTERVAL_MS;
>> > +			}
>> > +
>>
>> If xe_bo_defrag_one() returns error, code does backoff and retry but with the same BO
>> at the head of the list which can fail again (more so if that BO is a large BO).
>> Not sure if that is fine or we should move the failing bo in the list.
>>
>
>Yes, we retry the same BO which I think is fine. See below my next
>answer relates.
>
>> Also, if the BO is large and returns needs_more, code backsoff and retries until that
>> large BO is gets beneficial order. Would it be better instead to move on to other BOs
>> without the backoff?
>
>Again I don't think so. The defrag worker grabs X amount of 2M pages per
>pass (default 32M). I don't think it matter which BO is grabs the pages
>for, the goal is just to drain the entire list eventually. I don't see
>value in rotating the BO which we grabbing pages for - either we will
>get pages or not; The BO actually has nothing to do with the memory
>acquire step.
>

For the needs_more case I agree — it comes down to list ordering policy
(FIFO vs. size-aware), and since the aggregate work to drain the list is
the same either way, that's fine to leave as-is and tune later if needed.
For the ret-failure case though, I think it's a bit different: today a
single BO's failure backs off the whole worker for up to 15s, stalling
every other listed BO regardless of whether they'd have hit the same
failure. Was that intentional, or worth reconsidering — e.g. only backing
off further attempts on that specific BO rather than the whole run?"

Niranjana

>>
>> > +			xe_bo_put(bo);
>> > +			requeue = true;
>> > +			break;
>> > +		}
>> > +
>> > +		xe_bo_put(bo);
>> > +	}
>> > +
>> > +	/*
>> > +	 * Decide whether to reschedule:
>> > +	 *
>> > +	 *  - The loop hit its per-run limit (defrag_bytes >=
>> > +	 *    XE_BO_DEFRAG_SIZE_LIMIT): we stopped early to spread the work out,
>> > +	 *    so requeue at the default interval (reset here since this run made
>> > +	 *    progress) whenever the list still has entries.
>> > +	 *
>> > +	 *  - The loop aborted on a failed defrag (requeue): retry later at the
>> > +	 *    backed-off interval computed above.
>> > +	 *
>> > +	 *  - The loop drained the list (broke on the empty list): nothing left to
>> > +	 *    do, so stop scheduling. A fresh enqueue will kick the worker again.
>> > +	 */
>> > +	if (defrag_bytes >= XE_BO_DEFRAG_SIZE_LIMIT) {
>> > +		struct xe_bo *bo;
>> > +
>> > +		scoped_guard(spinlock, &xe->mem.defrag.lock) {
>> > +			bo = list_first_entry_or_null(&xe->mem.defrag.list,
>> > +						      struct xe_bo, defrag_link);
>> > +			xe->mem.defrag.interval_ms = XE_BO_DEFRAG_INTERVAL_MS;
>> > +		}
>> > +
>> > +		if (bo)
>> > +			xe_bo_defrag_schedule(xe);
>> > +	} else if (requeue) {
>> > +		xe_bo_defrag_schedule(xe);
>> > +	}
>> > +
>> > +	xe_pm_runtime_put(xe);
>> > +	drm_dev_exit(idx);
>> > +}
>> > +
>> > static int xe_bo_move(struct ttm_buffer_object *ttm_bo, bool evict,
>> > 		      struct ttm_operation_ctx *ctx,
>> > 		      struct ttm_resource *new_mem,
>> > diff --git a/drivers/gpu/drm/xe/xe_bo.h b/drivers/gpu/drm/xe/xe_bo.h
>> > index 32211016a722..38d50f8122cb 100644
>> > --- a/drivers/gpu/drm/xe/xe_bo.h
>> > +++ b/drivers/gpu/drm/xe/xe_bo.h
>> > @@ -226,6 +226,7 @@ int xe_bo_pin(struct xe_bo *bo, struct drm_exec *exec);
>> > void xe_bo_unpin_external(struct xe_bo *bo);
>> > void xe_bo_unpin(struct xe_bo *bo);
>> > void xe_bo_defrag_init_early(struct xe_device *xe);
>> > +int xe_bo_defrag_init(struct xe_device *xe);
>> > int xe_bo_validate(struct xe_bo *bo, struct xe_vm *vm, bool allow_res_evict,
>> > 		   struct drm_exec *exec);
>> >
>> > diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
>> > index bb93425a5c70..19d38e14c910 100644
>> > --- a/drivers/gpu/drm/xe/xe_device.c
>> > +++ b/drivers/gpu/drm/xe/xe_device.c
>> > @@ -1069,6 +1069,15 @@ int xe_device_probe(struct xe_device *xe)
>> > 			return err;
>> > 	}
>> >
>> > +	/*
>> > +	 * Register the defrag worker teardown now that the migrate contexts it
>> > +	 * depends on are initialized, so devm's reverse-order cleanup stops the
>> > +	 * worker before those contexts are torn down.
>> > +	 */
>> > +	err = xe_bo_defrag_init(xe);
>> > +	if (err)
>> > +		return err;
>> > +
>>
>> There is a sashiko reported bug here regarding probe failing earlier than this
>> teardown registration causing teardown not waiting for worker to finish. Not
>> sure if there will be any defrag list at that time, but probably work a fix
>> for completeness?
>>
>
>Yes, let me make sure that is fixed.
>
>Matt
>
>> Niranjana
>>
>> > 	err = xe_pagefault_init(xe);
>> > 	if (err)
>> > 		return err;
>> > diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
>> > index 9e6244d8f41b..6e68add4d652 100644
>> > --- a/drivers/gpu/drm/xe/xe_device_types.h
>> > +++ b/drivers/gpu/drm/xe/xe_device_types.h
>> > @@ -314,6 +314,17 @@ struct xe_device {
>> > 			 * @mem.defrag.list.
>> > 			 */
>> > 			atomic_t count;
>> > +			/**
>> > +			 * @mem.defrag.worker: Delayed worker that walks
>> > +			 * @mem.defrag.list trying to reallocate BO backing
>> > +			 * store at the device's beneficial order.
>> > +			 */
>> > +			struct delayed_work worker;
>> > +			/**
>> > +			 * @mem.defrag.interval_ms: Reschedule interval for
>> > +			 * @mem.defrag.worker, in milliseconds.
>> > +			 */
>> > +			unsigned int interval_ms;
>> > 		} defrag;
>> > 	} mem;
>> >
>> > --
>> > 2.34.1
>> >

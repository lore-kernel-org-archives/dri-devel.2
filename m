Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61AC9606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:33:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A8LS8ZbR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE54B10E3B4;
	Fri, 11 Dec 2026 10:32:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F19C10E329;
 Fri, 11 Dec 2026 10:32:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796985170; x=1828521170;
 h=content-transfer-encoding:date:message-id:cc:subject:
 from:to:references:in-reply-to:mime-version;
 bh=egVCQEyadFU+Z6PHuesce6zYTbITZNy/pfLMKRlcuzQ=;
 b=A8LS8ZbRU9YBUfDPOWW9DLgSp/+bP+eap6y4zxIzURTRW9dKcG8j7uAm
 L1e1u2G8RkIsRnBnVymLHwQ2/0xjHsvyBkX+im7wwcY0VebTOMV5JaHux
 6danMMjpyaZkAed2j/B/s3LXXSM/xFMbC0Kajgyc1NGrOK+r1A5e9xY57
 T773joSYOMRpgPvHcwT52nB2ZapeqJdJr3kOkRtRsgFGZ/buVgqvpnIT3
 FgLE/VwguKr1k10yaAO3Aj5RXBVetqqO6e1HeeYdCnSeDWDAk1+b7e1bd
 DelRP81yyrHBQObLw7MnytqY9+Ua2EweEEsK7MXuarqK8ncIzk5h4/ZnU g==;
X-CSE-ConnectionGUID: fpm2gnWTTqWumow3GAd2iw==
X-CSE-MsgGUID: vRNIwoOmTWabudjEnQdn6A==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5883708"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5883708"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 02:32:46 -0800
X-CSE-ConnectionGUID: ZHhFlJFORfupUOHx/6DciA==
X-CSE-MsgGUID: QMcRxx4PRf6LJLJ7pMxszw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16381886"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 02:32:45 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 02:32:44 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 02:32:44 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.70) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 02:32:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gcilbdeAFf3wzl4PNGWappPOIOBbSEx7TIFaPrYRyINWDU+zM6Y0YyejWcWxDU9XwGF/pO+nzJ8dlJYqXGhYJFSuWnlgxIIC5Gxdpt3VIVCeQd2HiOOCekkle/XszvVtdWXQj2WzgbvKBO7Nx3L+/oSWo1TrykYnYQeviG7878lYp/isUxwvNfGz7LgrMuvBjN/JxWr7lKizqJrco/IIA2NH0BanTW139V5bCfThcLF1iIjzc+9oFVnm3igZdjJp/osJFjrlfrZ1+8hT0HYoabH2pWoT47n0eDuUJ9OUvmd738yX9T5PHDWS/GfW90rCGfxssyBAIwt/0ZXR0nEehw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=egVCQEyadFU+Z6PHuesce6zYTbITZNy/pfLMKRlcuzQ=;
 b=laGYMwsQKeb6UQB7voeffYMIe4Q0gResuN9tNRKjGZn9BQU1htewMTU5LWmx3VLpm8nfTkIvqGFC6CA9F1fQnej+mDf4ShhIO8ZR9C9uuytoXkPWR1ta4QJzk/3SorRes581HNQ0PLm3bXJIFHrw7WfylkATH6sbwKBNhkBpcOEoWadz579wNTco46pEALy3J0WposwzhiQ912ZxHhUKUbLhyBlCJk8Z9owpOQwjFNMyPK9jEm6cSK5nz928lIE1POt2ENDZcsdYTW7tcN93CE1+31Aj3hPaA36EXLo3OzUoCcOlE4iUoyzA9KZKKr+Xy6RpDORkf36RtSZHrn1//g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by MN7PR11MB765673.namprd11.prod.outlook.com (2603:10b6:208:5f2::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Fri, 11 Dec
 2026 10:32:36 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%4]) with mapi id 15.21.0688.015; Fri, 11 Dec 2026
 10:32:36 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 11:32:49 +0100
Message-Id: <DNHU2UHV1FWC.BKRHHDTQGLDF@intel.com>
CC: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, David Airlie
 <airlied@gmail.com>, Krzysztof Karas <krzysztof.karas@intel.com>, "Sebastian
 Brzezinka" <sebastian.brzezinka@intel.com>, Janusz Krzysztofik
 <janusz.krzysztofik@linux.intel.com>, Andi Shyti
 <andi.shyti@linux.intel.com>, Krzysztof Niemiec <krzysztof.niemiec@intel.com>
Subject: Re: [PATCH v4 1/2] drm: Set dev->registered back to false in
 drm_dev_register()'s error path
From: "Sebastian Brzezinka" <sebastian.brzezinka@intel.com>
To: Krzysztof Niemiec <krzysztof.niemiec@intel.com>,
 <dri-devel@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>
X-Mailer: aerc 0.22.1
References: <20261104230555.71107-1-krzysztof.niemiec@intel.com>
 <20261104230555.71107-2-krzysztof.niemiec@intel.com>
In-Reply-To: <20261104230555.71107-2-krzysztof.niemiec@intel.com>
X-ClientProxiedBy: VI4PEPF0000011E.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:808:1::8a7) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|MN7PR11MB765673:EE_
X-MS-Office365-Filtering-Correlation-Id: e8163c1e-2c22-408d-963d-08df577212b4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261021121427099003|261021135927099003|261102123227099003|261022105027099003|261026140227099003|261022075727099003|261028144727099003|10067099003|56012099006|261009223027099003|4143699003|11063799006|5023799004|6133799003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: TBdgVNn8u0nAqbix1iwE96PL8XNwXVth0CiDTNnQWBcg66ATvAZ4u3vAeuqRXNkyoqDaKVBjCe28C8zdZzL6MR3vODHx4AhEy7yeUuxQ/mncX9tzf5c32EcF6Z4lWXgyU8GFpWoynoaBheI07xRmdyB9IVSmx56V8q+g28Oqr4XuqV5nQhZ1+xvkJmKiZuU8u/EliGvf9hp+1a9YxENipy1mRAymxIE1ibcW8Nq1MMeujk1Li15B2nxo2Ew1NdUNZ9uXmpTssZ9jWDldJ3aPtZyJ3+/Vbo84pMg4aY0TPFHiv8KnyQuEus+EkMGrx4PftSgUQc0htYNLW4ceypVi63GVTRZfPX/1OpAj/66ZwZYsOG/ceGtN6Sh1pS6xSbzbTJHd/ntU2SGuhqTo3NlK3/w0UmWd8+ti0DdJ1Fy9ocMQhzlp3p+IAUy3QF5XZhD1EL4ecAfJkIgohdAccAXGalAve5TNyxNTAHElbz00AHtBjx6l0C2XmAbjiNfBBUNcBqepAmS5+K3wR4lDJ7lXHktl9KPv2lZhY4S0ATUaNvZHCXGLTeJP0NlzhW6b/v/CiQPiVVRvebfxE9jPV3EVXpshryLUBPSc4OHyOga4r/EILLYMDxoTLLzkw60XMX957dbng8iBDhvNOkvK6t64pK+qev5AJMXLdWbIcSVqCm0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261021121427099003)(261021135927099003)(261102123227099003)(261022105027099003)(261026140227099003)(261022075727099003)(261028144727099003)(10067099003)(56012099006)(261009223027099003)(4143699003)(11063799006)(5023799004)(6133799003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?US9BcTBnZUFxdDR1ZitJc2tsV0tDNGxsQ0xLRXFxdjE0aXpJVVp6WEIzby9y?=
 =?utf-8?B?eWpQYStwOER3Y01zaDBiNjVlS0RLdnh5Zm1lTmYzSVNYMitqcVdJUjlrMm91?=
 =?utf-8?B?OWlSMGZrYnVWdlBmQkFPYjh0U3JxZC9KaWxtMEhwU2k4M0g5U21aVjlQVUlk?=
 =?utf-8?B?OWRVTHpvU1lTS0ZqakxMRTZ0ZGdrWmtBb0laZUQ4WTdDbUNsci93RjkzL3lF?=
 =?utf-8?B?R2Y1bWR4MUZMVjVQRzBCTUZQc0NzaEZmc3MzY1h6Q3QzQjJmZTZHaVczZWIr?=
 =?utf-8?B?dUpSM296Qjhqb2xTaWsrUjNkQTRYOWR1U0pFVC9XUXpZbnRIMzhGUjMrWVNp?=
 =?utf-8?B?VDFYMmtLU09hdTVBSURNaUlLM1FnOWFjYTYwY3BrSnIzZVJwODdxdE4wY1kw?=
 =?utf-8?B?T3ZBbm0xNVZ6SG1kN0o2UE43T0hsZnlCdWRqRjY3LzJocGVrT3Q5RW1XZ3Na?=
 =?utf-8?B?aFVkZWV1T2JHNmZjckJJc1RiaWxJRnBsQmVMZWdHak1lb1V0bzNzK2FQZXpL?=
 =?utf-8?B?YjgzOUp3SzFwQnlyT2YyeTl0YzdtUit6Ymxnb1pWem5uZ1dVcGh3SUQ3cFZ3?=
 =?utf-8?B?eFVmMitra1hxQzg2MTBYZ01GK3ZHUDllZVZKYndRdTJuNlM5UHMyU3ZSWjVI?=
 =?utf-8?B?ZGRHeGhTU3haNGVWTGNFd1VVQ0tYT09QcitYZkM5T2w5L2tWZXdGVTFwVExO?=
 =?utf-8?B?MzZVQ0pkRWp5WHh0Zk1GcU8vdDdsYTlqN3hHZEdPcS82Uk9CQm1tOWhraWU5?=
 =?utf-8?B?NXlzS3pHc3gvMGpsak9XcmFTVDAvNnVaS3dEbFM0TTBKbzVaUURJVGlIK0g5?=
 =?utf-8?B?MnpobmRMekJDWEl6TW0wNXhMTWhXMlduaFdPUEFjV0w0Y01uNkd3N1dOWGIr?=
 =?utf-8?B?aGtxS2UrWWRpaTZ5QXB3VDdJMzY1WDE2WkRnbFlRcVdIcDZRL3MrR0VzZWZG?=
 =?utf-8?B?UU1iOE51dTRvM2huZ2ZwU3pCTHVZQzdIOTVZbFA5aVgvSy9rZEFnYld1aFRr?=
 =?utf-8?B?aG1sYUZnWDJSYmV5VEZORjBMVG1tb1BZMXhwZ0t3SVNvc2E2eU1heHNCV0hj?=
 =?utf-8?B?WWNOYkphQnQ2OXdHckptWjFxdkpiTktsZEJmQUhPSHdMc1ZoWkN6NDEyMUI3?=
 =?utf-8?B?SmdtVC9tY254WEM5WU5VaXdUOFJXTyt2UjVNTXhUWmxNOTRJRERUR3N1dFc4?=
 =?utf-8?B?c2hSWW0zR1J5Z3JKdWdKcVphWXl4WjVndUdYVk91MVdLOXdmUWx6YUVNVmYx?=
 =?utf-8?B?NzdQNlZZcjJFUEM5ZUQyaERFK3h5L3JORXVDMHA5a09OcGJoQzd4K010ZUxk?=
 =?utf-8?B?V1NvbmpxMHlpdVk4UmtNcFFXZ0xtdDkyVVp3Y2FTTW1Zemp0QXBqR0RuYkhO?=
 =?utf-8?B?c3h1RVNoMlhUZUtBdzY2ZFh4WmZXMGJPQ0p3dVh2OExnSjY5WE1WZmFBT1Ew?=
 =?utf-8?B?VmsrV0xCYXdKNFN5TE9wY2FlU3FSNnVqYkIyRWljTGwvcTlTR2dkNlpvWExQ?=
 =?utf-8?B?MWRZT3pDTjFnSS9rSXlCeFRMQ0NCMTgxS0s5bWQxQ0dKeGhGV2VLajExWmdE?=
 =?utf-8?B?d0lIcnhuN0M2dUVHZGY2MlVId1RHR2tqRWROUDVWWHFOS0VhMU9RSkFxdVM2?=
 =?utf-8?B?d1BQYU02Q09LY3pvZFZLRW1VK3BtaW5jMkpTTUptdW5yMi81M3pCNkJPYXVK?=
 =?utf-8?B?S0s5dWFDN2RWK3RYQjdqVzFiVlhVOElQeWtRT0ZQZVVHQ3c1WWk5MW5ISDRD?=
 =?utf-8?B?SVRxRzFLVW5UVFdkRTFlMjhBNkRTcHcwNTFNTWNvTWU0ZzhtYjE5cXp2T0pZ?=
 =?utf-8?B?UGpYZG5NbkF3QWFLN3JNYWE2dHZjV0FpbUppMVhiTElCK244c0JxWFl6ODZT?=
 =?utf-8?B?MkZwVWV6WnJWcGtnalc3ejU2NW5rTElMMUlqRVNzZFdYL2RCcm1PVkpDWEhq?=
 =?utf-8?B?anlzdTBJZGU1WGRvV0djTFpNN0JzVzBpZXJtc1RLdjUvRGpVWWE5S3p6S2NY?=
 =?utf-8?B?c1NiVXFtcW4yQW9aQ2gvWkwxQ1hRVmxTM3lheSt0TzJWK1NNQ2JjbEdqbEQ4?=
 =?utf-8?B?Z1ZkYzZveGtaS2hBMkdpQ2xVNHFBeGNjQ1E5MkZhWnkxc1NPY2NYYmlZUytj?=
 =?utf-8?B?S25UZTVFWXJPdWJPOVNuaERldm5OTWZyT21FOS82WXNuZEhhcjR6blNicGs4?=
 =?utf-8?B?bWdYeXlmd0daVUZCaUdaWjdWZithVGNOVHVzdnJkbEd1TExIQk9hYmtNeFBv?=
 =?utf-8?B?ZFd6bUJ2N01iM2dOMGZhZUR5S2xXTnZjdG9iY0JlaUtMOVFJYm9ZbDRTYmdz?=
 =?utf-8?B?ZnE3cWl6N3ZCenQ1SGU2MUJIQWd6dTc4dU12Nm1DZm5vN2JOekVISFU4WkZE?=
 =?utf-8?Q?kFoSnkAewnYPddoM=3D?=
X-Exchange-RoutingPolicyChecked: CJFfnQB+jb+WhOgYeFM5brg1IEuNa04ZmgdPdgqhJrOYxWA04HALkXykKHTtN1oUrKyDvo/fHzGQefCoviQdwsV2qXOnAPGoa0lD2u4QrOCQcMzV+2UGbLrkUCMR8Uvc5HbCVMiWK9DZgo1rr1Lm1A0hBepdmpPidU4wvr/TPLVdB5sCPHrccjPa8+59XP1zGsG7oXqTMOY1TTjcQV4qFepldOa5Z80dP4wfuKXnmcZjxoVkqKHZwBDOFlzUfjLsWqwqY89Igep7FyDU+P0JWO/LfVk9GpcHj6ZgFbIvk3jcsFxjmWOEd+t4kQQo2aadhP3riHiPIUbUQORiiB3wtQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: e8163c1e-2c22-408d-963d-08df577212b4
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 10:32:36.2738 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xs8x5NxkDM6grQlafJ2pUWOe7gEilN96MmWqDotleiknuBUOfmCkKTx2hvRnoG8lkljPo4eQyv0sd1n5kOX/0wRt7nltnNyd3DEuzWRZ1ao=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN7PR11MB765673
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu Nov 5, 2026 at 12:05 AM CET, Krzysztof Niemiec wrote:
> The dev->registered variable was initially added in such a way that it
> is only set after all functions that could have failed have been called
> and haven't returned an error. However, since then, the function
> drm_modeset_register_all() is being checked for its return value, which
> opens a possibility of failing the register after setting the registered
> variable anyway. drm_dev_register() cleans up after itself in case of
> failure, mimicking the functions called in drm_dev_unregister(), with
> the exception of drm_client_sysrq_unregister() and
> drm_panic_unregister() (_register() counterparts of which are not
> checked for their return values), and the dev->registered flag.
>
> This creates a situation in which after calling drm_dev_register()
> nothing is registered (as the function entered an error path and cleaned
> up), but the device is reported as being registered according to the
> dev->registered variable.
>
> This, for example, confuses the WARN_ON() in drm_mode_object_register(),
> which is raised if a non-dynamic mode object is attempted to be
> unregistered in between the drm_dev_register() and drm_dev_unregister()
> calls. If drm_dev_register() fails - meaning the device *isn't*
> registered - currently it still reports dev->registered =3D true, which
> triggers the WARN_ON(), even though the usage is correct in that instance=
.
>
> What is more, commit 6915190a50e8 ("drm/client: Support emergency restore
> via sysrq for all clients") introduced a new WARN_ON and added
> drm_client_sysrq_register/unregister() calls to the drm device
> register/unregister paths. Client sysrqs are registered only when
> drm_dev_register() is sure to complete without failures, but
> drm_client_sysrq_unregister() gets called every time during
> drm_dev_unregister() and prints warning messages whenever the caller trie=
s
> to clean up the mess with immediate unregistration.
>
> Set dev->registered back to false in the error path to prevent this.
>
> Co-developed-by: Krzysztof Karas <krzysztof.karas@intel.com>
> Signed-off-by: Krzysztof Karas <krzysztof.karas@intel.com>
> Signed-off-by: Krzysztof Niemiec <krzysztof.niemiec@intel.com>
> ---
Reviewed-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>

--
BR
Sebastian

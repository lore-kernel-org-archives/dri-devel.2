Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D047606A325
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 00:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QFsMH56f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A4CE010F550;
	Tue,  1 Dec 2026 00:03:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 77ADC10E6B0;
 Tue,  1 Dec 2026 00:03:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796083391; x=1827619391;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Et6KFRu5QfwKXl+V0lma917JJoSVjVDHtr+umOQySsg=;
 b=QFsMH56fX/mo8zZ4ZJ1ovu8A3Yd9HHkGSn4KS7mk6MYfv77A0WeKN5ne
 JVVHQO6q6gXoouLkEAto7M/3mmPcrjI2o9Nn5QX3azMf7RujQErAJBLFj
 4Vc5Pwtj2nirZ3ctiy8oDi8vwEqKB31J0HGnzDTiuLJ1OVWWqB2OUANW9
 BgQcBfNeSYascTiFx0qhW8GWVOkjLjQZE3VxQDThBDBCroktkk8xgPGAx
 84ABDduaejqDgO7+PMdelHNZrJAM9oWgwUzDk8J059f3pjgQAAfag95JN
 Xr9FpgpxbfKSPVHqIJD/TagnxXmJSmefIkobG7GdYv1KnYLBPj1mabOPd g==;
X-CSE-ConnectionGUID: uyX+e4cERsKj/e3QdjBeKg==
X-CSE-MsgGUID: cD6Mx+VLS/6CKW+tce+gIg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4937841"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4937841"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 16:03:10 -0800
X-CSE-ConnectionGUID: GBfkSa5nR4qB17aFP/6HBg==
X-CSE-MsgGUID: bDm39qNcTeS1xk863c6uLw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13077251"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 16:03:10 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 16:03:09 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 16:03:09 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.27) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 16:03:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iXh9Jka/AtGHpHlZsRbptG0/DC9QmfqI+PJtbtVvyNE5jVpEabTHPTWudESgGn6lpQsXtyLj31UPjsS5B1O1/nDXLMXBDrQaKHK9WiI9yhPToMtsNcpJBRMCshLXmaRiRwgNKCgPwdfy8hCIXLynFJEzVPpkUmZEklS3qcUqxsK2Ktt4bpGj2tstbmsXeQ8L7ahmBvg/w5KHJW+fGawX+t8UkhigDwjk/4nK0Ot05JsV5d3e6FxK1mYn7dxO1khBxNdTnkno6zTOTIrf771Vs9+L0xP+G8OhKhwJCyCSuqrbfHXQTAFXX/t4z28+Z4odshERKRii5T4TP/bK5ZBy7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Et6KFRu5QfwKXl+V0lma917JJoSVjVDHtr+umOQySsg=;
 b=u3AuhEaPGmnvjoeOGeGBUcTqpXKcIxYDT+BoVe6RHG/amQ8O6+yZk1DnTckL4dYkTQlABBz0bLzYBSVkcEOhdVYuj8cK7mCgZnVJ5GL64xx9tn/zLT6uRd492nx73WLvq6d5ypc5H8ttLzdaOKCdouze1910Lqau22WJ9aQwhaD7d/zHVw+gvbTxs+eJmcsob2Eaaa7atUSCz5rD0czcc5wunSudhNgUzrTf2xBpla3zIixGeQoHBbzKjhK+Jc/WmM0NypKJGGZ8A1+w69AKFKNNJe1rs4/kANKx2dT0WzDDgXAkt0+yBJjgTTMhMMqhojB1zaL+M10T2aKd1rrqsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH0PR11MB5524.namprd11.prod.outlook.com (2603:10b6:610:d7::6)
 by SJ0PR11MB4973.namprd11.prod.outlook.com (2603:10b6:a03:2de::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 00:03:06 +0000
Received: from CH0PR11MB5524.namprd11.prod.outlook.com
 ([fe80::21eb:d2a4:d1af:5d46]) by CH0PR11MB5524.namprd11.prod.outlook.com
 ([fe80::21eb:d2a4:d1af:5d46%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 00:03:06 +0000
Message-ID: <6ffcd4b5-4b40-4ec1-964f-3f0eb5c492f8@intel.com>
Date: Mon, 30 Nov 2026 16:02:12 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 05/20] drm/xe: Implement SR-IOV and eudebug exclusivity
To: Mika Kuoppala <mika.kuoppala@linux.intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <simona.vetter@ffwll.ch>, <matthew.brost@intel.com>,
 <christian.koenig@amd.com>, <thomas.hellstrom@linux.intel.com>,
 <joonas.lahtinen@linux.intel.com>, <gustavo.sousa@intel.com>,
 <jan.maslak@intel.com>, <dominik.karol.piatkowski@intel.com>,
 <rodrigo.vivi@intel.com>, <andrzej.hajda@intel.com>,
 <matthew.auld@intel.com>, <maciej.patelczyk@intel.com>,
 <michal.wajdeczko@intel.com>, <dri-devel@lists.freedesktop.org>, "Christoph
 Manszewski" <christoph.manszewski@intel.com>
References: <20261109135549.4128280-1-mika.kuoppala@linux.intel.com>
 <20261109135549.4128280-6-mika.kuoppala@linux.intel.com>
Content-Language: en-US
From: Gwan-gyeong Mun <gwan-gyeong.mun@intel.com>
In-Reply-To: <20261109135549.4128280-6-mika.kuoppala@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW3PR06CA0022.namprd06.prod.outlook.com
 (2603:10b6:303:2a::27) To CH0PR11MB5524.namprd11.prod.outlook.com
 (2603:10b6:610:d7::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH0PR11MB5524:EE_|SJ0PR11MB4973:EE_
X-MS-Office365-Filtering-Correlation-Id: aa194d16-4300-4345-f03f-08df4f3e7a20
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|10067099003|5023799004|11063799006|56012099006|261022105027099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info: qF+01XI4SkpIFsAClBss8ZrxrfcJmsh+Lq65J2qA6cBp/BMqBiVolxxMocRNNvsBu0qMvDZpRvNSzhHkTpevfqW0aXIbjU++WKJ5fiUI4RqSlBJZmmUhGQfp/UpcO1OXhXIH8TgXAvXx1JR/M7fe1q4lXrfOolQ+Z8ZpgY5rq8n73NOwjmTq3kdbb8VGZ5kMpjylOzDmWrus9i6gvKTXR5Ib3Et1II0P5FhEaAjvCfkFWUm2cOnJPEoXfgbZcqRRdEdzG91FDrCD73HEBYwkdhvNC8ulD2SqInsRDeuPV00qwwZ6pNbf7gdc9FZ0nzBzYhxtWE3GsK+NYVWeNFlqfCvpEZVXsMgsgKGQyBD/17fPneLc4oOZVaI9KncsBU2eJwwtKHPwYX0bHrdQwAi6ensSI/T5FZOuN0b7ulgFD5LSCyhCIYak7MeOL6bxWxEGfbF9aH/1o3/ssdO5InIKIR4kFMD+uQ5ZSrKoEG39a7x9lHOGgz7aDyx7R8ur9qqiopMlL+y9imMbelvnaqyqbn3wb9NqUkIQ7XY9ZtKxz5cIPoFyS8McqIwvC6g0Ok1au9kJjNxFkh1qe656EL7WBcjbQcwl7e/BsGt1TVpF6dbq2NSumgaKPr2wA9vhCS+pZOMZWJbXIdqL6+J38BXmGq2MuXyGkAI0K3Ect6h94ac=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH0PR11MB5524.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(5023799004)(11063799006)(56012099006)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VXFsOFBDajZtNVlWOVlpazVtekdEOFVoa0t3a3FxSm9PTU8zZ0FtSStVbjhk?=
 =?utf-8?B?WVdnODEySXlURUt6SHBUS2NvMlBpYm1kQ3RjSWZxVzllb1ZhZ3JqOEMwMUdS?=
 =?utf-8?B?STB6RnJNcGpQdTJyUWVVUExTV1Z1ejlTV0RQNVczQVFSbmFnWnhwRWZGUXZ1?=
 =?utf-8?B?b2Zsd3RyNm5CU0FYZWRiNVNWbXB5MHRuYmFONDFsZXhLK3l3d0dhYjNmd2p3?=
 =?utf-8?B?UStObjl3cHhnRUk3dXlpOWtnSGhFSU9QTmNIZW5CTHdkYnY1UWVKT0diK0N1?=
 =?utf-8?B?ZmdvUlVPeS96dzZzb0VESmpEMFV1OWFETnQwNGtSYjJIWWpDUjArQ1ZSY1or?=
 =?utf-8?B?QkUrZ0xEL3FReXlRaWNOQVh1Rk02K2xIWXY1Vzk5QVhlR2xERDl5OW8vdUhO?=
 =?utf-8?B?T2NHVENrT3pKLzZUOTEwOE9tZ0dJenFHZUMvaU02d1UvRXZtM2FsS0wxRGxD?=
 =?utf-8?B?dnZZTFZJSnRva3ZjVFk0V25oOEZhL0toc3hBYXhBZ1lkQ2lpSHdkOURic2Jt?=
 =?utf-8?B?dHRXRk5pZG9tcFNBUzJBK2plR0pNblQ1c0FLTUsxeW5rMVZYWHJMNzFWUkx4?=
 =?utf-8?B?aEszTEZPQmk1d2pEMTFCeitIRUcyNHEyN09CNDNFUElmZU9mbkhiQW5HQ2t2?=
 =?utf-8?B?NkhCYXBxZkN4VThMSm9tOUdZa3FLaXpJclpEZVg2OHNta3VQdlRVNEVsOFdK?=
 =?utf-8?B?SHVOK21qVHRKL3RRQlV1N0JpUWlCT1EyaE4wRTRVM1JHS01SdVI4ZVhjTlJl?=
 =?utf-8?B?OGp5N0hBaUw4K3BOYmE4RmVBSys2UkI0ZEpZRk96OWV2TzdCeWtkdU05cXJr?=
 =?utf-8?B?dUNNYUJmdlJlUVBvaFJTM1FGU1JCajhHcGxNY0pSaEVwZzZScWkra0g1Sm1O?=
 =?utf-8?B?RjF1VlZGUWxERW1Mc1FLOU5qaVV0OTdwMFFRTTB6RUhHWDZSYmJ5UlR4NXlw?=
 =?utf-8?B?WXZiS1BzUHR2WlFSQlpxRHNrQlFNc2RtM0M3c24wZ2FkbDVvVXA3RmpscmhQ?=
 =?utf-8?B?UCt0dWExZCtOR05XcGt4YjRmbm91OHY1aWkrYVc4QmJzb1VyS1Y3b2drb1Iy?=
 =?utf-8?B?NUtneU1xUzd1a3dUQ0d1c1dSdm8waE1uNlRYMkRoTXF6UG5JSXpaRENhYmhi?=
 =?utf-8?B?SHNGYUFFaTJhUTkxZ2dSWTRrU0RXS3RqVUZ4SFc5MEdJS2I0UVNwZ1VoWGps?=
 =?utf-8?B?V05ubmQrS3VxaXhRbmpSNVJaZ3dUWjFCZFpBWjNxVHZETXFLb0pDd0dnK2li?=
 =?utf-8?B?VDMzOUNTckVOM0hzSUtTdmNmQlJCUkx4MXdsNk1hTnE3UVdMRVpmSWZTK28v?=
 =?utf-8?B?N0VCajZCQTdSUkRiSHEydEQ0Um9WSCtKb0JNajFyaHBnNmROK1NUTTd2SGtK?=
 =?utf-8?B?dzIzL3hiUkJGcUx1dUVjVXFHdFBzeW8ySk9XYWM1UkJ5NUZJR1ZnYnJPUDZ1?=
 =?utf-8?B?aWgxL21FNy9NZ05iNkVyT3U4WWJQM0RoWjV2OGY2bWFoRmZGRU9reXdHSXlX?=
 =?utf-8?B?VUQrdlIxUXlPNVpKYldJNW9VYVdhSmlvbFFUdDYrS3E0MGhYMGg2NDhEMTM3?=
 =?utf-8?B?Mms5cTZzMDNQQm5jWUU0NWtHeFhZMnk2aGVRMTdFMkVyRDJlT0lEaGZsdHBX?=
 =?utf-8?B?WjAyNVlsR1pLY0RVdXFtRERQWXJXR3gwL3JMWEEvaW9lem1uWGU0RVBGMmdq?=
 =?utf-8?B?c0dXRmJ2VjlNWUFEYnJMblFPMWkrZzZtY2FtTXNFVGUrU2lGZFIrcGdDQllz?=
 =?utf-8?B?VmFvOTVkSGZpY2xjL2s4aUdCWWFLUHArY3VqejRmSEZuNFFjKzRqTnRzTUpu?=
 =?utf-8?B?VWlMNDZjTVhGMVlSZUh1SWMwWXQxSWRFSkkrT3VVTFNGUGpwREVCdDQ0Q0dt?=
 =?utf-8?B?ZTJnUjdHN1FHWjl0bGp5RXQwT2gzODlWUEthRVVhalhZRjF4MlIrRjZpdXpk?=
 =?utf-8?B?QVRDeXpwMnMxK2lNSHB1M2xYVkVpb0hOVzNkSzJFY0FHL05MK1h6OEdjWTZz?=
 =?utf-8?B?MXdudGJFd1JrcDdNc3lBcGErVHlIMmF6MUFtVGlkckhSZG1aelRGUUVJMWN3?=
 =?utf-8?B?cnl6aGZ5QjNmZVUzNnpmMFpkMDk1aE9WQ2lqa1A2VkhkbFluVWFsN1IwbVp4?=
 =?utf-8?B?czVrQnJxL0VXaDR4YnVWSnRCRjh6OUNteDlZdUxKYXBuUURLd1FIUEE0VTU3?=
 =?utf-8?B?SWt3QXI1SFBuNkV5QWozNk9yTnBVWVdQVFk2YUVENHgrdStoc3lkSkJDQzll?=
 =?utf-8?B?QmJzOUpiUUR0UTA1c3dKemIrc2IrK1BXbThDSFZTcUNSS09pWkd3WHZoUEE5?=
 =?utf-8?B?OUVMNjdvZ3BKaGZLUmhxOGhtekN4c3F5Y2RBeEJxTitIZEZRRGcrQXBDTWQr?=
 =?utf-8?Q?uqqfXCdtXrxx1W6M=3D?=
X-Exchange-RoutingPolicyChecked: INRY+1FbaiJKmWhySU8wbTYz6jr0evJJeCxACx5BPLT5BgC+GQnlyfFgFulEJcVtO2Y0+PM/edbZkOPKWG9lAWlGb+NXNygvh/GzVFilHSVkuWEKjAjM1z/bXIXCp8eQrbvs3Tk17wy6X0wGGRnsp247TVE897yPTZxXh0omDD6IBfytEKUw9J6EuoOALjWydhe1U+4gixujXwFfdJ7q2gv0S6uVXkYjTmpGYAIXyeh8DeUEHQxI8oesnumO55dT1RPOX6IYrE1eFEw1QZPgRRa35fAt+7JoDxSc4CjxOjotwYwmvW0XZEcDKWkmpozn5SkLNQvmMkqCIMx8+7CZeA==
X-MS-Exchange-CrossTenant-Network-Message-Id: aa194d16-4300-4345-f03f-08df4f3e7a20
X-MS-Exchange-CrossTenant-AuthSource: CH0PR11MB5524.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 00:03:06.7340 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: c0HlJK77rUrb9nDg6iLyxQlSmUO+2rj1SHkL4Z2Cajl4/OrWpENNW6N/GZkg1sZMy5H4yOdnMtuaLMW/yV7//e01DM9IRAK+eICt+nWQkjc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4973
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/9/26 5:55 AM, Mika Kuoppala wrote:
> From: Christoph Manszewski <christoph.manszewski@intel.com>
> 
> EU debug functionality relies on access to specific mmio registers.
> Since VFs don't have access to those registers and in order to avoid
> interference with VFs, make SR-IOV and eudebug functionality exclusive.
> I.e. don't allow enabling eudebug in VF mode and don't allow enabling
> eudebug when any VFs are enabled. Likewise, don't allow enabling
> VFs when eudebug is enabled.
> 
> v2: initialize lock early (Sashiko)
> v3: say why eudebug was refused (Claude)
> v4: avoid racing with work (Sashiko)
> v5: - don't log per VF probe (Sashiko)
> v6: - cap_state under eudebug.lock (Mika)
> v7: - poll stop comment: a PF waits the last round out (Sashiko)
> v8: - move right after the interface documentation, the vm access, EU
>        control, attention worker and live tests patches now cover their
>        own parts (Mika)
> 
> Signed-off-by: Christoph Manszewski <christoph.manszewski@intel.com>
> Signed-off-by: Maciej Patelczyk <maciej.patelczyk@intel.com>
> Signed-off-by: Mika Kuoppala <mika.kuoppala@linux.intel.com>
> ---
>   .../ABI/testing/sysfs-driver-intel-xe-eudebug |  4 ++++
>   drivers/gpu/drm/xe/xe_eudebug.c               | 21 +++++++++++++++++++
>   2 files changed, 25 insertions(+)
> 
> diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-eudebug b/Documentation/ABI/testing/sysfs-driver-intel-xe-eudebug
> index 26aff5116b8a..884a791789ad 100644
> --- a/Documentation/ABI/testing/sysfs-driver-intel-xe-eudebug
> +++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-eudebug
> @@ -34,3 +34,7 @@ Description:	RW. Controls whether the EU debugger interface is armed for
>   		CONFIG_DRM_XE_EUDEBUG and the interface was set up at probe
>   		time. If probe could not set it up, the attribute is absent
>   		and the connect ioctl fails with -EOPNOTSUPP.
> +
> +		On an SR-IOV VF the attribute is absent. On a PF, writing 1
> +		while VFs are enabled fails with -EBUSY, and while the
> +		interface is enabled enabling VFs fails with -EPERM.
> diff --git a/drivers/gpu/drm/xe/xe_eudebug.c b/drivers/gpu/drm/xe/xe_eudebug.c
> index d18ba28f43b1..ad8e1c02f20b 100644
> --- a/drivers/gpu/drm/xe/xe_eudebug.c
> +++ b/drivers/gpu/drm/xe/xe_eudebug.c
> @@ -17,6 +17,7 @@
>   #include "xe_eudebug.h"
>   #include "xe_eudebug_types.h"
>   #include "xe_macros.h"
> +#include "xe_sriov_pf.h"
>   #include "xe_vm.h"
>   
>   /**
> @@ -1203,6 +1204,8 @@ void xe_eudebug_file_close(struct xe_file *xef)
>   
>   static int xe_eudebug_enable(struct xe_device *xe, bool enable)
>   {
> +	int ret;
> +
>   	guard(mutex)(&xe->eudebug.lock);
>   
>   	if (xe->eudebug.cap_state == XE_EUDEBUG_CAP_NOT_SUPPORTED)
> @@ -1214,9 +1217,21 @@ static int xe_eudebug_enable(struct xe_device *xe, bool enable)
>   	if (enable == __xe_eudebug_is_enabled(xe))
>   		return 0;
>   
> +	/* Lock VFs out first, so that a refusal leaves nothing to take back */
> +	if (enable && IS_SRIOV_PF(xe)) {
> +		ret = xe_sriov_pf_lockdown(xe);
> +		if (ret) {
> +			drm_dbg(&xe->drm, "Can't enable eudebug: VFs are enabled\n");
> +			return ret;
> +		}
> +	}
> +
>   	set_cap_state(xe, enable ?
>   		      XE_EUDEBUG_CAP_ENABLED : XE_EUDEBUG_CAP_DISABLED);
>   
> +	if (!enable && IS_SRIOV_PF(xe))
> +		xe_sriov_pf_end_lockdown(xe);
> +
>   	return 0;
>   }
>   
> @@ -1288,6 +1303,11 @@ void xe_eudebug_init(struct xe_device *xe)
>   	if (xe->eudebug.cap_state == XE_EUDEBUG_CAP_NOT_SUPPORTED)
>   		return;
>   
> +	if (IS_SRIOV_VF(xe)) {
> +		drm_dbg(&xe->drm, "eudebug not available in SR-IOV VF mode\n");
> +		goto out_not_supported;
> +	}
> +
>   	err = devm_add_action_or_reset(dev->dev, xe_eudebug_sysfs_fini, xe);
>   	if (err)
>   		goto out_err;
> @@ -1307,6 +1327,7 @@ void xe_eudebug_init(struct xe_device *xe)
>   out_err:
>   	drm_warn(&xe->drm, "eudebug disabled, init fail: %d\n", err);
>   
> +out_not_supported:
>   	scoped_guard(mutex, &xe->eudebug.lock)
>   		set_cap_state(xe, XE_EUDEBUG_CAP_NOT_SUPPORTED);
>   }

Looks good to me.

Reviewed-by: Gwan-gyeong Mun <gwan-gyeong.mun@intel.com>


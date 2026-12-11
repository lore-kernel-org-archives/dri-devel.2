Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB858606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 05:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TZL8aJJQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1ACD110E4DD;
	Fri, 11 Dec 2026 05:09:11 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011006.outbound.protection.outlook.com [52.101.52.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 818A210E4DD;
 Fri, 11 Dec 2026 05:09:05 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UN6zmJwGlUohjI2Qx+P25JQK/4kAAor2zTdCQlU2GmD+PV2NLiO9OOf2FvqYrpR/FxPysH7ytwNE8nOjb0r5ZXAUm5hJCzQYIbnTssU3/ujJcKtucs3idbzcJPsBQ0B/7cytmJESq6tHQyKlODhFaAQdpboUoKL6AaTtCYkeTJG6RJsqckSHqPGapAcjEJ0uJJ877Sh94deqDWX1iNhHC3dlE1ku5MTM1CJG3uF/3NuiJJqBicB5zMSvc8na0HbuOSf2q6LAYb0NiZjxzz5koFlzclerEpAW5cKs1/QjkHcdKSR1/RW8jqv3mFMxv5abmVCcEd6rakEnXkcfdfG4bA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2R1jwO+3I2ui3Df/0pKRAX4HLRptqN0/WxBVehzPhMk=;
 b=v5CUjq2iUXNl3pz2WtfqIjjHbec+sCFepTBJxJtcrwzSGFPyu11dj9R1UIdGw+q1UqqhMs4YGBcIFYjn9iVTBrpJgy17Eq1QUvnJf6eSQodBMs0itCO67TVdjsESrPa1rUuBzMlE+K09NQIIrfNIXs8vxba30gOQsT0a38cDTDurLeC85Ja9Zg1guoKEZklJYC3/ukzAUzEiqR3oPzqbREpZ5ZFleBI4r806NYPElllP+qxN/dMUcfP7nHjEx4pMdQYfUdU64a02OBNebt+S0CWyliKSjqPmvaNRFsd6QoJoTcHyZxM/7/9bWTAKrAnAe93o9VuxUOi3U1Us91HIyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2R1jwO+3I2ui3Df/0pKRAX4HLRptqN0/WxBVehzPhMk=;
 b=TZL8aJJQDLvKcgW2Bo+iFRV3QZFxRgn4zSXTJ0qH75dYkN9/jwJ/CUmtlgY+EBqNBQV1KolyWHFt5r3rJeIYim5h56zZl1Ofb//qcsTGcD0tZlnahakRwYIR4IIX5yonTEk00CBxNnwzNt3rJAemJ6ugQi7fSH4tqoNxa796fItyqVbCZ6gzSsfYZDf0AXlUt2uZu7DZv8k0cdKbTqwM9p+wmgevTYbgp0XEEXgOJWTPFzUOS3dkUcq+LpUhjeXbPcFAKtDChzRmHV+Bf5Ew2eubr8evpFLe7wgIMrLXOcOIm4mes/Lwr6d1jNjqH2RgcHKU1AJnZrGwB9zafg6mww==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by MW4PR12MB6825.namprd12.prod.outlook.com (2603:10b6:303:20d::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 05:09:01 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 05:09:01 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 14:08:57 +0900
Message-Id: <DNHN6VIH55FN.11CHWCQV8511P@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun Feng"
 <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Trevor
 Gross" <tmgross@umich.edu>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "Jonathan Corbet"
 <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy Dunlap"
 <rdunlap@infradead.org>, "John Hubbard" <jhubbard@nvidia.com>, "Alistair
 Popple" <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Zhi Wang"
 <zhiw@nvidia.com>, "Alok Kumar" <alkumar@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <rust-for-linux@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH 09/15] gpu: nova-core: gsp: drain the message queue
 while waiting for GSP suspend
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Eliot Courtney" <ecourtney@nvidia.com>
References: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
 <20261203-b4-r000-switch-v1-9-b1463ec6dae2@nvidia.com>
 <DNBO1S1E1492.31ZNAOWG9Q72U@nvidia.com>
In-Reply-To: <DNBO1S1E1492.31ZNAOWG9Q72U@nvidia.com>
X-ClientProxiedBy: TY4PR01CA0031.jpnprd01.prod.outlook.com
 (2603:1096:405:2bd::9) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|MW4PR12MB6825:EE_
X-MS-Office365-Filtering-Correlation-Id: 769a7060-816a-4027-c9a1-08df5744de29
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|10070799003|23010399003|366016|7416014|376014|4143699003|5023799004|11063799006|261009223027099003|3023799007|22082099003|18002099003|10067099003|261022105027099003|261102123227099003|56012099006|261026121527099003|261022075727099003|261028144727099003|261021121427099003|261026140227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: vhXNKSAUFUQQ5ZpItgJFNEZS0slV5oBN6ABUqgMNOVma7TL5S9sgPFIo3bn83yIR6SH+cOCOqo5kg70ZyerBdX7LcYx33AayWIB9YH6/QBJsMeJ/BQAos9tw2CaxavzylCeDU96qJOM6QEaKIRLOC7LVhO0cW/KqKR1tjvFmwbt9TzI/iAML3D3+/IAYAXRGKSNY+TQs/Iaby3mdagyC28bqk7txrO5oLqtyes+CsPmbrmtG5fhztOIUoQB0cszgJt9oX4pYCjPOSD0mzVUIgk+86rDd36TuzDIVGu9rDtQgDjv85gSeOJrmsEiVVVEgx/ejmSLJ0U/mIcpFUXVZvKYGj6uIj5+SeWojVeWCr0BSUUkAHhBVBQ08BdKJz7mP/O2VR0jdydWxX/K71qXi/k4Cda3Yd94uURev8ypKtOKI388h4u/H24wJgg+DMCCeznKb9zZyZsJbRNjuA6hkTnw/DIzGGBQ3C2HLSkZI8vaRrFwohMfL8bkqQ0Hs11SFl/4jxG8eRTAZIqxBiW+3j102fGX4suZF5JnK9j7jzfOcho5NaucbGErNOnSMR+6iPYterjeIxoWFnR+ew8J+3SkVUY942FDpV6FHLV65XeyCLIA2IprmyDCtgggEjOieVw6s1COrSYLObAwCvhWPMiYSWipSFcR9ID6aAiIHOA4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(10070799003)(23010399003)(366016)(7416014)(376014)(4143699003)(5023799004)(11063799006)(261009223027099003)(3023799007)(22082099003)(18002099003)(10067099003)(261022105027099003)(261102123227099003)(56012099006)(261026121527099003)(261022075727099003)(261028144727099003)(261021121427099003)(261026140227099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UmhpcFJINVpVb3lOVVpnY2xkaTltRnFmSjFMZ1JDdHRUSVk2NW1mSGErSHBo?=
 =?utf-8?B?Z0pPeXpVcTE5K3Q3WkVkS1Y4N0JMdXl5b0NrR2JKcmZvLzRmQ2o5U25MZEo2?=
 =?utf-8?B?ZEppdC9WbjFsdUhwYTNYZzJUVlVsV1k1QmZKUkt5MFhaNmF1emRoNzl6Wi8r?=
 =?utf-8?B?a1J3a0JHREUvaFBrY1F3V0J2dzV6TjZ0WDg2V2VGMldyRUI2ejVJSWNMTGFD?=
 =?utf-8?B?cW5wZE9malkzeEVGelZLNUZLbS9xMGU3RFVUeVlJS1hTYW9TdndsVExIVC8y?=
 =?utf-8?B?ejMxckNPMFlsN1NZZE1jUllWOHVpd3MvTlFQWjN2NFU3ZS94dGVwSVFOQWJW?=
 =?utf-8?B?eVM3bXh6dElGRHdSZG15b0Z2TlRzWFBsYWQzUG42Mk02czVmeG8rZkNRc0Ex?=
 =?utf-8?B?aDJDd1cveEFGdHN3cEwzTDBlUWc5R3ltWEhWYW9WbzdHbkxCc2phRmF0NGRu?=
 =?utf-8?B?MzdFYkg5MEd3VVdvd3JlWC93aHVMNWpqQmZKSVRMbFluT242TFlmWEl6KzN0?=
 =?utf-8?B?UERzNkJvZWJNdnFmQUVjemVvank0aFh0cjRyTlJFTzRiM2JNVUZDYWRsRTVM?=
 =?utf-8?B?aHFWQjI4dVIrQ2k5VnF0Q0xGZ2VkVzZwRjVjK0FJRlhvYjVaQmNUVHpWbVla?=
 =?utf-8?B?cDEvcUJ2T3F1M0h5TElncHMxcFc5SUFKczJQUitMUVZXVFJEL0RJc0lnQkpx?=
 =?utf-8?B?V2ZraG5oNGV6ek85dkFXT1ZqOVhTcnNtQnliclQrcEI1bmZVUzh6bC9HMTRW?=
 =?utf-8?B?TkxpcnNYbFFsLzFkL0lxQjhkZE9iRnpQZ3k1TFljWHhLL3dCd0NLY09mQVZt?=
 =?utf-8?B?RUp1a2RRTytHaEVTRk9KRTlOby9ZN1JMY1M3MXdYclFMNzduR3BhSnMxV2xw?=
 =?utf-8?B?L1dBN05Ca1FOekpscjZnVG8zZExEU09icGpiMlhOVXhOSFJJTnlvK0g1L1Z1?=
 =?utf-8?B?T3B2M05xSm81bTdvcUduV20yZCtTdFJXK3FDNDA0cHd4OE81NkVhWG9Ndm9z?=
 =?utf-8?B?RUMrVEN3eG9qeEJSQlFRakNpSHMxcjZiUEZNaVhjOUlCUlc5UWU2dzB0QzQw?=
 =?utf-8?B?amFpUGZOaTFud3NqWVR6a0JncEdHeWkvTVBNbVNOVndyVk4rSDFVUDh4NzVS?=
 =?utf-8?B?c2k2RnUvUms4aEF4TFQ0TmlZL1RmbFQ1ZVdqaG1tb2orRDl4ZDA5cGFHMWM5?=
 =?utf-8?B?eTJTVXJuOGlBekovOFFPV1REMzNpZXMvZzZCZU02U2EyaEltZFlsZXpLVXpa?=
 =?utf-8?B?V3pheHc2c0ZGKzl0dTloRW1yV0J6OEMvNjJqNTB6ZlhCcitzWEhGT0crLzJs?=
 =?utf-8?B?TTF2OWUxOEpZN0gzc1BuQXZZVG1hb3JONjVYY0xtVFd0R2VNNXd0RjhiVExl?=
 =?utf-8?B?NU16M1R5SE4zb2dmMldUM0VCZFFBTE9OOWJSdWdYclNRand6dVJOejJRNFJw?=
 =?utf-8?B?OWpMOG8rTW85RjJYclFiRE1sclgxRUtnVmh3Tm9Qcmt2ZTRPZHJtSDBFVElZ?=
 =?utf-8?B?YVNhcTh1UVVTZEtid1RCZkMvY3NJNTI4VC9WSEV1czd6TWVuR2RwWW1heGUv?=
 =?utf-8?B?VG5VNWM3NlBSS2szL29qWE8rWURkQzlBRVE1a0tQNWU5OGorcTFzRWtRY3Qv?=
 =?utf-8?B?VFZ4SlQxUGNHcHJPdjZFMHp1OXJzUmY4a2ZsTnFSTUVRRGo2RmRwaGFnb0M0?=
 =?utf-8?B?Nm9OeTlyQ1RZdHl3N2pEamhPY21aSE9wVStxakI1d0VVSmh0akNQUUN2aHM0?=
 =?utf-8?B?UzRsSlJZNVg3V0FTSVhTdDVWdkNyQjZNVWU2Mnk1eU03L3lpSlI0Zm1PcmtS?=
 =?utf-8?B?U25mMUVWUjl5VmdWd0ZqSlYyS29UR2txMGMyUUFWb0lCVk1uMGxBZWhxZXlD?=
 =?utf-8?B?T0RlQU91UTBacEZvRXMxM0hMdkxjVTk2QjJLYlJqSXMvL3hXakk5OEhxTjFY?=
 =?utf-8?B?V1MzQXVySlo2R3U5dXIyY3hHdHVWVEpnRnB1ejhGZ0Ribk5oQ1Avdm1ROGNx?=
 =?utf-8?B?Ym40SlAvU2JiQ1BGZjV4Ui9jMVp5UmlHSE1OSU1SM1M0aXRQeFY5bUhjS3hO?=
 =?utf-8?B?OXVtY0dCcEpOTUYvbnZBS2o1eEFudnRyYy9lQXhGeGJTTzA4ci91S1ppN0JN?=
 =?utf-8?B?dzNPdjNvcU4yejdsdGtEV3BQdWI4am53VHFjYUlsNkYxa1lZamhlVTNIQjZY?=
 =?utf-8?B?MlVaUy8vMkFLeWJ0RWJ4R01aUVA1RG05V3FYNHV4WkdUdWdPeTlzTFNQR1VP?=
 =?utf-8?B?NGhiWTZBaDcyV05QY3FEUTZFRjB4T2pQeFk0RHcySVl1TU9wZG5kbXk3d2xO?=
 =?utf-8?B?MHhETkpGYlJWcWVDMFJjejRzby9lTFlHcWQ1Zm1lV2hNeXRUOHJnTksxU29Z?=
 =?utf-8?Q?VT0GizXhRI9F+YS892yU/3mNItqbGjefaZaouGQRDcgzw?=
X-MS-Exchange-AntiSpam-MessageData-1: pO2RhnLTo035SA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 769a7060-816a-4027-c9a1-08df5744de29
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 05:09:00.8065 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MXuknmGWYmdRxY68QIOkNCH+N/Nb24Q+cOfaQ7a+My72i9N+dv9b8s9JTmmDf1LAMgxOoIbGpDyrnUvNgJy2IQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6825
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

On Fri Dec 4, 2026 at 1:33 PM JST, Eliot Courtney wrote:
> On Thu Dec 3, 2026 at 9:09 PM JST, Alexandre Courbot wrote:
>> From: John Hubbard <jhubbard@nvidia.com>
>>
>> Unlike r570's UnloadingGuestDriver RPC, which GSP-RM answers only once
>> it is ready to suspend, r000's GSP_SUSPEND command has no reply, and
>> GSP-RM posts messages while tearing down. Because the GSP event
>> interrupt is already unregistered before unload(), nothing drains the
>> queue during the wait for the RISC-V core to suspend.
>>
>> Drain the message queue on each poll iteration of shutdown_gsp(). On
>> r570, drain() returns immediately when no message is pending and
>> consumes any trailing events posted after the UnloadingGuestDriver
>> reply.
>>
>> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
>> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
>> ---
>>  drivers/gpu/nova-core/gsp/boot.rs | 15 +++++++++++++--
>>  1 file changed, 13 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/gpu/nova-core/gsp/boot.rs b/drivers/gpu/nova-core/g=
sp/boot.rs
>> index 2904f1ac7459..fb474e5984a8 100644
>> --- a/drivers/gpu/nova-core/gsp/boot.rs
>> +++ b/drivers/gpu/nova-core/gsp/boot.rs
>> @@ -106,8 +106,19 @@ fn shutdown_gsp(
>>          // Command to shut the GSP down.
>>          cmdq.send_rpc_command(commands::rpc::UnloadingGuestDriver::new(=
mode))?;
>> =20
>> -        // Wait until GSP signals it is suspended.
>> -        gsp_falcon.wait_for_processor_suspend()
>> +        // Wait until GSP signals it is suspended. GSP-RM posts message=
s while it suspends, and the
>> +        // GSP event interrupt is already freed, so this poll drains th=
em.
>> +        read_poll_timeout(
>> +            || {
>> +                cmdq.drain()?;
>
> not for this patch, but we might consider adding a timeout to drain() to
> handle a misbehaving firmware or something

Let me add one to the r000 follow-ups series.


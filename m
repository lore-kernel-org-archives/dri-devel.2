Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC1B606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:14:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Zr40i5Rj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2DEA7112216;
	Tue, 15 Dec 2026 19:14:23 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012034.outbound.protection.outlook.com
 [40.93.195.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4BFB9112216
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 19:14:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cpqVkFTUb/USqUWN1L7veJgl//Yh5vkR7LQdBTBzUa3/j6SMPG0jMoblKGToB8IcsQAKdwd5jsWEtwvWACjqwIYPZ92jTGLiE1Q/lC9OkaMYsqWR5Ho2BE3CV7UwiFLVHQsyJoxtbQE4MjuvghrQxZ53b30e4CQClRpq3yjOnfdsusCDEDiHZmVxWC8NpaO0ur2+sNd5I9fNzplvbuztSmrkK7VuBqsrycU4pkSbQ+D/RP7MKpBjIIt0dBXiKWrvDi0JTUHVQ9SoyP0L9VSgymv9nqQVI1kMPBizPhHig2l0GqiyIO5OCSc7rAlWERkFyjfl3hh+tGyFTHsXYiuzYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rtZKrG/DNCiGOCS6wcVaC4+6Tjnil34aA2a+WKBI/Ck=;
 b=naU0LS4ErQ0ysdxADusZzZPLl2J2GL5nSb2NRI2oTpwh79S7R3fFwB40qTPYVRxc4UVI4mXyLvsKvj4VCc9zgkkv3s/7Ur575VmqunXkRrhFDpaHbDb442Zw0/r+FtvXdbjcuQmVgTVvlxegeT6igLk0CSS33ceN3lCXFs7pxHyroPn3Xo8jStcRsaQjOAXsAiXFIVe/mm1Fr9Z6ljuGiIra5vNL3NB4kuYraujFD/IGVkLpr9gAVp74bMO5IHwNLbywuZwLkyVA0RoQH3xOpRv6RIkUvDaaw3w8tXbJCFhLsegjj1dFRLfhEpE+3/qc1h2GV4zQT6yKyvMavaK55g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rtZKrG/DNCiGOCS6wcVaC4+6Tjnil34aA2a+WKBI/Ck=;
 b=Zr40i5RjzVxmdXC2kUz/un8sO7sIwtsfaITtwuC4nqtQzb7cF1B2uE7PulfVUAJLfaqui9WK3LbuxxAXmNYibCKxPoXwtcV2fUn0MU1tg/QRk2LwA86NAGFsR0IqsvV/mLtwbU6oHEJRD98kek1vwrc//+E1E3bi6jW1R/xWxHntvh05KV1Ay8QnOv84oEFDBH/bQN+BYIsMWbvGc0WvSA02zIu4xtsL93vrpXffJqF4aFOFdVS1o01oWSUr4guMsn1xRm6meYi2d7u6V+U0Z6VWPIk9i74D1vcnf+CL4Bjr6+yKtChTKs+F4jD//YwIJO3/C2lTwuCLn7DYqgaKpQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by PH8PR12MB6746.namprd12.prod.outlook.com (2603:10b6:510:1c1::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 19:14:10 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 19:14:10 +0000
Message-ID: <67d0fa3a-4b96-42c4-8616-23563ff6e816@nvidia.com>
Date: Tue, 15 Dec 2026 11:14:07 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] gpu: nova-core: fwsec: use zerocopy instead of
 transmute::FromBytes
To: Gary Guo <gary@garyguo.net>, adamelkerkouri@protonmail.com,
 Danilo Krummrich <dakr@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>,
 Alice Ryhl <aliceryhl@google.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>,
 Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, =?UTF-8?Q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>
Cc: nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
References: <20261213-nova-fwsec-zerocopy-v1-1-f0ec32ca3506@protonmail.com>
 <10da5f83-e1b0-4d94-8026-b3fc44172b56@nvidia.com>
 <DNL84GGE6MM3.NY1558NYOQYY@garyguo.net>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <DNL84GGE6MM3.NY1558NYOQYY@garyguo.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR13CA0240.namprd13.prod.outlook.com
 (2603:10b6:a03:2c1::35) To SA1PR12MB5614.namprd12.prod.outlook.com
 (2603:10b6:806:228::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|PH8PR12MB6746:EE_
X-MS-Office365-Filtering-Correlation-Id: c687e73b-8f12-48ad-f808-08df5adf98c2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|7416014|376014|1800799024|22082099003|18002099003|921020|10067099003|261026140227099003|261026121527099003|261021135927099003|261102123227099003|261021121427099003|261028144727099003|261022105027099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: QdZbIbjwVEX7YkMqI80wvZlrpWBXeEUxIl7KLT3vZ/o3SymSPU8oLdzl54IKVehksdowaox1vOvMC4uqgzAV9SBtd18BlDnVk9q78AzNmPF97cBYPpr0CzlI+tv4zNgkgnk46BCI8C5PvydQf8XBPfzmKnify4ZU2p94XjD3sD1IorJCiiKRJImUu14xJjG1t8NvemM8RpMsFIvKcYrclH4PHjwoKdfqlhohlCjrRGgohK9yf8lz9WHfCmoXFX9VRxBFexAlei3yWQkrR19B1Wr4dXnsUASsAfKQko+9/AYKxCkupY3ioZuiyASF10/PUGat7WdotlgLUuYNH5sByCW2Kle2ogq5WRg4TbWnRyCRW9ImtLrTLf6dng5RZwCnhmqaIGNqPWDgdKoH+yvEKdxjRUZiF9s64NcLqX0go9EmhcR2b79zXFfq3ykz9ZrKvDfs/+f3PWhGH0mnGjH12dwIW23AXc08V5QQ2I16XqtHZID4sCsiZksJK9dE5V41qyGtKpawAjRVdPt4zx2ybH57/FtWEZ3ge39seTFgTwE4jNwMCtAZyqUrK6yv4n2kYfH7MON/+Xv4QJAjbw+5Zoa0CriUvT0dBz8MKmDRtJEf0/NLYYht0kzgyaRXbhi93FelBHtRhoaUuR+cL6hwoJSEcakR/ebrtspdFgW0renOfN6uDL20vLG2QTdKB8JkF2owK9Pgq28xgGceroSHdg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR12MB5614.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(22082099003)(18002099003)(921020)(10067099003)(261026140227099003)(261026121527099003)(261021135927099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022105027099003)(6133799003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?L2xIZkViUDRCM2ZqOVd4THp5ZXBaekhUeUxmbmJXRSt1UmliZUFQeFd5bmxl?=
 =?utf-8?B?bW1pNlpZVUxVeUR2MnFaeWJYVllTUU4yYXpOUEVKaW90cUN1b21LRFNLU2l4?=
 =?utf-8?B?K1JWeTRMdzRPWFJ1dmRMOGpqU1dra082UTdpSmZpV1JEVWRIeTBXZ2dtNW9N?=
 =?utf-8?B?M0tqZjQyQThrZlJMdkxBOVVXYXNkMmxUVXg1ZjJGWUVCSzliOWtrUDRMckdi?=
 =?utf-8?B?S1pZQmlTWlRMUmxJaTByUlZmUE1tb0RtcmdIblgwVDd1UVdpa3I3VU5jN0Rj?=
 =?utf-8?B?ckZyQ2hWVnVIUWdiNHlyOUFuQ3g2YW5xL0w0Y01lYVN3K0Z4dTZOcHFqczEv?=
 =?utf-8?B?STZYRWNMK0NFWnh4M0l3ZU9pSmxZT3FOTUhlcmU3ajQydk9iZlcrRlY1ZEFl?=
 =?utf-8?B?T2Z4YS9uSUhYeGg0V0hvOXh0ZGRKZ0FTUnIwRzgrd1MxWlBvRTVvZ285cXpq?=
 =?utf-8?B?VkFIaTd2N1loVW1pU2w4MUhaa3crZG82STJMcURSc0IrMDBHN1ZZVHdTZVlG?=
 =?utf-8?B?ZEpoc28yZy9laFAwV2dYOE50bmRINlIwYmxNd2dBY08xUWttaHhjU2lzT2VO?=
 =?utf-8?B?TGh3T2luaE50cnJIYUtyWnFZWVRCUmhCMkFHbVR1RllpaGoxWVp4b2MvME0x?=
 =?utf-8?B?cGFQUGxsbExpczh6bElJaVFVa2JhSGp6WURkUUwwRzhRY3krai9QWk1leXMx?=
 =?utf-8?B?NVA0bjZCSGpKUFpvT1JHcktGN1dEeWdYdEZqRWpTQnNnamxvNkFMWEY1dHFD?=
 =?utf-8?B?SzdWRVFzVGNETlhObHI5ZGdHTFNTSEFCY1NyVkRmdmtzaWxrU2FIeUlPbjBW?=
 =?utf-8?B?bWEwNG1LY3pLVHZFcFI1Zlh0RmpkUUl2ZFVtaGMvc0hwd25JQ2Q0OHRqV3NY?=
 =?utf-8?B?OFQrV0pvY0FQNjRZVHdiWExEY1BTTUdYSmdqU2xBTHdCd0h6MGNvMWtlOEpW?=
 =?utf-8?B?b1lWWUE0eERoZUhkbENGbWMzam5TQ0NQQkpmblVlNy9OK25TZUY2ZVJibk43?=
 =?utf-8?B?cjkxVEp1MnRncGZKOWQra3JJMkh5TVhUbFB6Q2krWnQ4bzlhTkpKUTZ6M0Zy?=
 =?utf-8?B?dHoyMXBIN0Z6bnBRMmFrbWRkR3JqZnZlWGdGSlBJYTNTNnN1MmFTWXJwMHE1?=
 =?utf-8?B?Tm0yNVh5aXJIQ2ZpZi9JN1lNMXlpWmZsRDhTZU9Jenh3bHpHQ3FTdTdUQ1dP?=
 =?utf-8?B?Kysya1FYa2ZFeXdNbmJMU2dzR3RrTFpSU1l1LzVSWEhIckhkVWdIWE1Gd1hl?=
 =?utf-8?B?a3dFUTRSZnVDVzRXcWhKUWlidjNxSTVFUjFqYjhTM2pOWFhZSHk2ZHFRZmlH?=
 =?utf-8?B?clNxR1VtOTFLcXRFdVQxREUrOGh1THFBYU9ocHFneWdObjdyWnJXenl2WlE2?=
 =?utf-8?B?YjRNNlF6RTRtVERvekhKS2wzMitCVWo3Rlhub1BnYVJqY2hWZEN2ZUhzYmNT?=
 =?utf-8?B?MXlBVUdYSVV1R2x1U0RacFhjRDJDM3FTT1EvOEF3YmppS09qNWdhQlM4QS8v?=
 =?utf-8?B?TUpoODFPM3EyRmRVWlM2dXVNcUY1MHNQczFIdDBHQ2cwWnNoMlRhdnVuRVRt?=
 =?utf-8?B?bFprbkJneXROWnQzZitmNElaZG5ZVFc3RFhBMjRoNjhwcXNSbzZEZVZkbFZ5?=
 =?utf-8?B?cHZaRlVoOXBIUzBVWHBlME9rbGd5QXdYMmREQjdER2JGSmFYak13SXY5SGZp?=
 =?utf-8?B?VmJmaEh1djdlajZBZnlEWUMzTkdmTG5Tenc1MkNUOHY1dXJWQ3RwRVBLbWFt?=
 =?utf-8?B?d1ArWnVjK1FXYUIwNmZnZEF1RWdNZTRrQmtRenZlNlpYeWFlUkNLM3JWU2lU?=
 =?utf-8?B?VmsrUDR6TDdWNU81RDJveVFUQU0vUy9FRE5WbldpT3FRdThVSkZEcG02QnBZ?=
 =?utf-8?B?VE9kdEFKZXZvVWl5R28xbnAyV1B4MDE1K0dLdVRqOS9nRjRFYWFTT0JuVVlP?=
 =?utf-8?B?NThIem54S3FrQ005cncra1dSZW1aRFp3K05UTm8xanFyOVg4RTJ1NTl0VHFo?=
 =?utf-8?B?dFJubzV3cTJlTlpCbnpINEF4NEdzcFBVSnNiRkNudGd3SlFuSHhoQjkvY2ZQ?=
 =?utf-8?B?M2cxcHppbUFyVHVzL0RMdHh6MHZTY08wZUR2aFF2UEJGZUpReUk0b3FVSEhV?=
 =?utf-8?B?VHZ3bFBsMzN0d2k1dTBMRk01N2I0VjBGa1VNWkNscmxMeXB4MmxSVU9ydklE?=
 =?utf-8?B?OEJPTlAyNldtM0RIZmFMcTd1MFFqY29aMXE4K1FUTUpZaktaNHlKZjJNS3Fo?=
 =?utf-8?B?NU1Jd0ZLRkd3bHFLaGdEMUJMVzhNUmduM3BLTG5hYUVJRWZ0UFlTNjExUWxU?=
 =?utf-8?B?SjBKOE1OTVREV3JHNWZDS3IyUVFSMHFGam01ekVaOHZnMGV1MXdGQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c687e73b-8f12-48ad-f808-08df5adf98c2
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:14:10.0191 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Vd45sdoU0QPjWA6kidmzljm1fyU2a1vJI5TaXWJPN2zq6svu+JEbZN8gmbfrH0pbmBD3cySR/yFYw5cJoRyq1A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6746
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 2:11 AM, Gary Guo wrote:
> On Tue Dec 15, 2026 at 2:48 AM GMT, John Hubbard wrote:
>> On 12/13/26 8:28 PM, Adam Elkerkouri via B4 Relay wrote:
>>> From: Adam Elkerkouri <adamelkerkouri@protonmail.com>
>>>
>>> Replace the manual `unsafe impl`s of `transmute::{FromBytes, AsBytes}`
>>> with `zerocopy` derives, and switch callers to `ref_from_prefix()` and
>>> `mut_from_prefix()`. This lets the compiler check the layout instead of
>>> relying on `SAFETY` comments. No functional change intended.
>>>
>>> Converted using Claude. I have reviewed and compiled, I have not
>>> runtime-tested.
>>
>> This is a device driver. Runtime testing, even if only on one particular
>> GPU, is a big part of the value of a patch to a this device driver. If
>> you are going to contribute to this project, I expect you to at least
>> least take the time to test whatever it is that you've posted.
> 
> I wouldn't encourage doing that for many other changes, especially Nova-targeted
> ones, but this one is part of RfL core cleanup (see the referenced GitHub issue)
> and for tree-wide changes it's often reasonable to only do human review + build
> testing. I often do that for tree-wide changes that affect Nova and Tyr and I
> have no way of testing Tyr at all.

Yes, agreed. My response here is aimed at a patch that is purely AI-generated,
by a new contributor who has never communicated with the community at all,
and who hasn't done any testing either. There is a steady trickle of this
kind of "contribution" attempt, and I think a slightly higher bar might
help. Maybe.

thanks,
-- 
John Hubbard

> 
> This change looks fair mechanical and it does look fine.
> 
> Best,
> Gary
> 
>>
>> If that's somehow too hard, then please consider looking at some other
>> project to send patches to.
>>
>> Also, some prior communication with the community can also ease the
>> way. It helps people figure out where a patch fits, in the spectrum
>> from "drive-by AI-generated noise", to "a human actually thought about
>> this and it is reasonable".
>>
>> thanks,
> 



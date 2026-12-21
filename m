Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A433606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=ZJX2tkd5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D401710F5CE;
	Tue, 22 Dec 2026 08:35:21 +0000 (UTC)
Received: from TYDPR03CU002.outbound.protection.outlook.com
 (mail-japaneastazon11023142.outbound.protection.outlook.com [52.101.127.142])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD9F810E1D7
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:53:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EhBXTArUy0aOEbupD7TeQ4cG9MNHgnUzhkqbKTcJdFHiIKnW2+FGjD/rFIa3Ky8pjhCyc1/94PnM4EMejcy+leOmnpAomm2LQ0k6hFNk46eU4iPrB97X4iEwchjdZLFT3Y90TgoQSY/ROaQ4v9uqcnynIDZRXxO6sUsghYy+B8e79vQr9ghV6yjDir3JV1gIpD8ovUoa4T04VURGPbdm4ZN81X+HiFZG5qAi3XEQpQ4cM9BggXeZ2X5Q7scd+jIRgAI3rNDaPo8xLgJSQljGVYlMNWPrdKMOoI5CbYfMfUJtsvrO3v4IzjlEvvga1VmDPiowSXkTmPscHuuFhGRM0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k3/CnNQzxTPcs+GqBydEmABVEiOCHFJZnaKSiwhH39c=;
 b=q1ooxklgqlGVYaWVNKzKMWgehp3K587tAkizz6hfjheqPFBxBRMoktjF2sp9sCFmBXQjTFUklnavv5mzTEkQi/d47SQim0vYd1WCBX9/tNjWvwAaUW/U3Yd7LRisX3PlqfaQ/cYcUqia4JSyxM/Osyf+4+N51RXT4gMCe5iUiVIiOQE2UM85fNAPDQY60Uskg747gB7NlpKEcnqsy+To0YT8CZ1gNGidDzWL9O3/iBu9PBG+hnpFZfglbSbEZwHfeLeTso+gm7VIyGImXQlNZXgQAk094GrpoJV66fzFAmYc6VK6PIW6LQo2EO3sjQFUNFLiQ/JZtT922b+5ORWZjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k3/CnNQzxTPcs+GqBydEmABVEiOCHFJZnaKSiwhH39c=;
 b=ZJX2tkd5zlagy2jGYTnTFTjQlfNaP+NODlYe3LvZzyHbi1QmVRPFV+D/PF/tLbp0SJ1MO5BmSGBBTCOm8DMS/1RDjrhGVYNawaF08IQeYcisHAJ8c8SLBCFp4jtBN9vUh6olkcb3Vs/YtrD6KTF6cMrs3JFIYxLNmVkQlvSoXZ1noNKqnok2BdRJ4ARdVXPdHcDUQr2UigywPOlHN0uc566g4aaIDcDWNp7Whbbu27l2EtYUPuzTzQZHV/2LDX2mjTiVxIolh64iMmDIgJqTD7ts9HpFcAKfhdpg6gbnmEKrRZMJZrZM5oU+Z7bh8bxNf04j7HXAjyvYLaDht+Nuow==
Received: from TYZPR03MB7396.apcprd03.prod.outlook.com (2603:1096:400:426::11)
 by TY0PR03MB6449.apcprd03.prod.outlook.com with HTTP via P2P;
 Mon, 21 Dec 2026 11:53:27 +0000
Received: from TYZPR03MB7396.apcprd03.prod.outlook.com
 ([fe80::40a1:563f:b017:5fb0]) by TYZPR03MB7396.apcprd03.prod.outlook.com
 ([fe80::40a1:563f:b017:5fb0%7]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 11:53:27 +0000
Message-ID: <fadefc03-9cd9-44c4-a952-474e8b81f370@amlogic.com>
Date: Mon, 21 Dec 2026 19:53:23 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/20] (no cover subject)
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
 <af956b31-e133-42ea-ac54-f62d259d96c0@linaro.org>
From: Ao Xu <ao.xu@amlogic.com>
In-Reply-To: <af956b31-e133-42ea-ac54-f62d259d96c0@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SG2PR04CA0210.apcprd04.prod.outlook.com
 (2603:1096:4:187::7) To TYZPR03MB7396.apcprd03.prod.outlook.com
 (2603:1096:400:426::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR03MB7396:EE_|TY0PR03MB6449:EE_
X-MS-PublicTrafficType: Email
client-request-id: d9e13fef-358a-473f-bbbd-c2f139f3e989
request-id: 819ba864-a9d8-405b-2b26-08df5f590657
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|366016|42112799006|1800799024|18002099003|22082099003|921020|10067099003|56012099006|261028144727099003|261102123227099003|261102124527099003|261009223027099003|261021121427099003|261022075727099003|261022105027099003|261022113327099003|261021123027099003|261026121527099003|261026140227099003|6133799003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: WublpEBiq9+LaAEYaQtZ5UCTB52yXQgFlCnrMM+pudn+qZJ6vM0grWzpLLSAAO+2yxDzMRC4lXpHyFQibTkDIjMeaI1P9kiNL678aPYpV6DXmwNPGZs8ZD84dcaSO9smfGnk/m9H9SPMrgJOs9MiKV7Hvm0FlcMRDBi3gNA6OeQ3A9KW4jCB+xC5h3X05TLYzBYrkqzutf94g5Pf/g8AIrNAyK+gJ0vh+AJUVqojpRjVGG99VNXI+7GuDlTNGo1fxB3Q2+PMrQ9+X2Ada420cLP6qMgjx9TnPem1y3zgu7Pw0lpa/0+X92FPDTY30hAhKYuSs49GI5EyiAq54vg+Q67fLFrxk17ZkGnmlp0/UVT3bDBLkdtd3JPlcQoUekNX9ylJ+0ny8ZyCjcJen+9JKff5CY2U3MYrJMUQUfgMmO0YbFpiMJO2ado3vSItlUvrlaS7r0AVNXT1gKr5mayWUZurKzGbECqrcaqRTx9wW8VrPQErsMIIiZf/rbNA+oR0CFs+W3T3eYkWckonIAq7YJwsJc+QzzpUSZMZGnEVDvEiiMm9Suo6Lu5ovnneY3O6onhRg15xu4yh7Y7S6JjT+oxCwBvOwOqlNwuaTn0lbjwzfaOzKee00inUsYYyzGIxDax0b4QsSFnF7/6qBCL5szhOkgnMXkVLRjl4JEAzEefI8sGBkT468B43Z3IH4Yqx2WbGy54462hjimrKsR2F7g==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(366016)(42112799006)(1800799024)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261102124527099003)(261009223027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261022113327099003)(261021123027099003)(261026121527099003)(261026140227099003)(6133799003)(4143699003)(11063799006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MHFkNlM4VHFmc2RBQkJiVHZLZ01IK3ozSnhhYmIwbzNoWmQvc3ZNVGhrcVJo?=
 =?utf-8?B?QktmeHJyKzNYSTVINldMM1dOSmVvOU10YytJOTMyVkFrSmN2dlJEbHVuS28w?=
 =?utf-8?B?eDJBR1hidlVKTFZ3Q2xkd0YxcFQ3WDROQXZiZFJQaHFuT29jaXJsaTkzc0RY?=
 =?utf-8?B?c3V5OC9XcFV0OTJFdHMrZWN3WDFySHFyUHhkZ2pDSjdrdzZSS3ZJYXJ1ZVpU?=
 =?utf-8?B?L2tGb2xqRXlrSHBUcVRyNHRLUllWbUEvM25yQ0NQdEVxZDh5cCthK3oyN3c3?=
 =?utf-8?B?WUtzazNRa1d0dFdCWVp4NXcyNWVPZ0g2MUtGMUloK0t4YUFrdGNSRWlTTkdC?=
 =?utf-8?B?Z04zL05kZmRDK3M3RHVUTllXMHRLQW5MQXFSeDNld2JMdVo4NCtnWlQ2L0d5?=
 =?utf-8?B?VFM3a1BMT0VRSU11OFZPODR3YjJoeTNScjF5cWFOZElTQWZxN3E4QjBXOC9M?=
 =?utf-8?B?OWkwdEExc1hvNDViaHFHK0p1ZkVINDNpU3d4NVRMdEwvalJJdUc3cDZRQURR?=
 =?utf-8?B?Y21KWHYzZk1MYUdTY29DR3NlSlltZUVoRG9WOHkvZ1VpZmJYT2VUb2hYUDl2?=
 =?utf-8?B?NnJJWTdrcjdjRXdLTWxUWG5TZE4rWHZTUUpxeG5lWnljTU9SOFI3bjNzSENH?=
 =?utf-8?B?M044RXRibXZvMU5VVm9tRG1YM3dPblNnUy9JRGFGSGRvdzVIQm5lTTM1VDRo?=
 =?utf-8?B?V3dIakFNKzRwdTlOZUp4NXhFcWZxcnFCem02NnRzT0xsQWw0dnpXRmVtZ01u?=
 =?utf-8?B?WG1DZVJhZ0FmaEJneW5pUVpFZVNEK09uVjFPenR0Mk51dzNuUGxhSkVRUVJo?=
 =?utf-8?B?VHRxc3RxREdkWDRnbVo5TjAxS0EvL2dKRlYvZUxpVTI3VWJHUmdPSHVIbUJE?=
 =?utf-8?B?Sk9zcUF2RkNVY2NoVmFGbUR5N1RqbGRVbUFyZGtnUE40UzIyTFBMRHhTbUlR?=
 =?utf-8?B?aEhFaVlaY21FQmpNa3l6dEJsYzhwaFM5bG9hTXdJTXlVdkFaUzVyOTlpTSt6?=
 =?utf-8?B?OWFhVWlYTVErUW05YjFyL1pXNDZYZUpCYzBGU01rMWZkS0xqNjMzdnRtQnVm?=
 =?utf-8?B?RmtIcHdXbjgwRHU0TFAyRnNFNDg1ZmgrNERTZFVPWFZPbU9INlZHUGZqbE1u?=
 =?utf-8?B?UG5tOEpZZC95Q3VUUnNIWUxBZE82bW9BQ0ZjQ3Q0QUZ4eVhlYW1sTTJjM1ps?=
 =?utf-8?B?eW1zcmhjSm9GK2lJblBnWndQYzlvbFNUeTBtR0RjRFowY2tlRHlJSUw1bUYy?=
 =?utf-8?B?eDNlU0pLUkFLY0Iwdi9GbGZwZVJ4c1NIMHZnL0hqTjFtYXhZU1pUWkxFSTdy?=
 =?utf-8?B?UWNJNE9CZHpaWExNN1ZQYy8wNjI5R0V6UWUyd2lXTlZIYXp5UGlJTE9UYVNj?=
 =?utf-8?B?VUxGUXZ1R2lFUWREY0QydjBNcElDYm9wSlJVZWYvK3kzeHFpYkxqbG5HVk81?=
 =?utf-8?B?N2dNbllrQXBRM1E1blJ4SU5ER0E5VWVHdG9CcjdBL0VzcjZyVG9FZHdlcy9y?=
 =?utf-8?B?ek14Q2tIdXhac2s3M3BUV1VldGdmT3lUaXRaS041Q0ZCS1F3eEpGMnRKMDY2?=
 =?utf-8?B?U1JBNGNOSDVhM1lhbWZVdFRTY0lMYy9YekNuQzJLUm9JaEtRN0NSam84WXJ4?=
 =?utf-8?B?RDVBMko0WVdHTXBvd0RuMDBUNkU5bGlkMmd2czF6d1VkWTJseUdKb3kwZXU1?=
 =?utf-8?B?V3pLYndKdStMeWJJSnlycCtxMVFUaXFLZFBLeGpqVDZ1UDlqVkRrYytGdnlK?=
 =?utf-8?B?R3JxakNneEhHZkJVRGszTGFzU3Z3WHRacjFBaFNKYkt4cFdxblFsWkZZSDZC?=
 =?utf-8?B?R0R1Ry9zbXVLUEZVZjNrVk9qdFhoakxBazdNa2RxbzJ6cjQ0UjltN0JJaDhh?=
 =?utf-8?B?Qm85ZnlhZ24vM2RQeTk5WjUwQlJ3Y1EwL1FUdTAxVUlLL2JCRkxNTGhWMVlo?=
 =?utf-8?B?aW5UN3k5TkZ1OVpFM3NxdHZIdjVBVFZHdmZEQllYNTJoVk5EQmd1aWpaUTFK?=
 =?utf-8?B?U0RIbE43bEVKd010SWdDaXNLLy8wSGpjNU5TZVVsc2FzT2RDQjd4ajlRMjZI?=
 =?utf-8?B?VjBNaXpuMHVFZ1FuZjlqVWlsWWxVWVJQNE1YMlFaYkZMYjZyUVFRSzk1ZmMx?=
 =?utf-8?B?R21meDNqdUx4UEU5dkhlNllsYmRwSXU3UGhNUklqQm91Q2lVNnE0VkE2aFRX?=
 =?utf-8?B?SldNS3lQME9FUWpWckh5QzlnTkRMUFlWaVkxamZTRHFjdDNkUzhkR2w1Nyt3?=
 =?utf-8?B?bGU2UXZmVVlXVFVvaFB1RjJSb1FSSVZOZUtoaGFOK0pLcjByRUt3QlZSMjlq?=
 =?utf-8?B?MkxUZEN4KzZxc0R0ekZKWmc4bUJleXlURlJsQXlkcngrbTl3TzlEQT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 819ba864-a9d8-405b-2b26-08df5f590657
X-MS-Exchange-CrossTenant-AuthSource: TYZPR03MB7396.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:53:27.4332 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FvZILVfu5QGTfsUC60HmC+N5NRn7h/lGxBM9wuhqwk846zlTQHU7tsVDobwbLE5Y/nX2duzXt4kTQl5A8j3DdQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY0PR03MB6449
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:34:15 +0000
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


在 2026/12/18 22:22, Neil Armstrong 写道:
> [ EXTERNAL EMAIL ]
>
> Hi,
>
> On 12/18/26 14:47, Ao Xu via B4 Relay wrote:
>> This series refactors the Amlogic Meson DRM driver to introduce a
>> block-based VPU pipeline framework.
>>
>> The existing driver handles VPU hardware configuration across several
>> large source files, including meson_plane.c, meson_overlay.c,
>> meson_viu.c and meson_vpp.c. Hardware-specific operations and SoC
>> variations are spread across these files, making the driver increasingly
>> difficult to maintain and extend to newer SoCs.
>>
>> The goal of this series is to separate hardware block implementations
>> from pipeline management and SoC-specific hardware descriptions,
>> while preserving the existing DRM atomic interfaces.
>>
>> Design overview
>>
>> The new framework introduces four main components:
>>
>> 1. RDMA
>>     The RDMA implementation is refactored to provide a more generic and
>>     maintainable register update mechanism.
>>
>>     RDMA provides the register update mechanism used by the VPU pipeline
>>     to synchronize hardware configuration changes with vblank.
>>
>> 2. VPU blocks
>>
>>     Each hardware block is represented by a common descriptor and
>>     operation interface.
>>
>>     Individual blocks implement their own initialization, atomic
>>     checking, configuration, enable and disable operations.
>>
>>     The initial implementation covers OSD MIF, OSD AFBC, OSD scaler,
>>     OSD blend, Video MIF, Video AFBC, Video scaler and VPP
>>     preblend/postblend.
>>
>> 3. VPU pipeline
>>
>>     A pipeline describes how hardware blocks are organized and
>>     coordinated for a display pipeline.
>>
>>     The framework manages block initialization, pipeline state,
>>     atomic checking and hardware updates.
>>
>>     Block configuration is performed according to the pipeline
>>     topology, keeping the hardware programming sequence independent
>>     of the DRM plane and CRTC implementations.
>>
>> 4. SoC-specific descriptions
>>
>>     Hardware capabilities, register offsets and pipeline topology
>>     are described through SoC-specific data structures.
>>
>>     This separates SoC variations from common block implementations
>>     and provides a foundation for supporting additional Meson SoCs.
>>
>> DRM integration
>>
>> The final patches integrate the framework into the existing DRM driver.
>>
>> Plane atomic operations populate the pipeline state with framebuffer,
>> source/destination geometry and blending information.
>>
>> The CRTC manages the pipeline state through its atomic state lifecycle
>> and triggers pipeline atomic checking and hardware updates during
>> atomic commits.
>>
>> The legacy plane and overlay hardware programming paths are replaced
>> by the corresponding VPU block implementations.
>>
>> This refactoring aims to improve code organization, reduce
>> SoC-specific conditionals in common hardware paths and make future
>> hardware extensions easier to maintain.
>>
>> Comments and suggestions are welcome.
>
> I need to more closer review, but due to the end of the year vacation,
> I won't be able to do a complete review until early January.
>
> But I have some initial comments:
> - I just merged an OSD2 plane feature on drm-misc-next, so always base 
> your work on drm-misc-next
> - I don't see the current RDMA code removed, so I'm puzzled here
> - The "old" DT should still work, so in this case you may need to still
> workaround and add a irq-less version for currently shipped DTs.
> - You didn't indicate if you actually tested this implementation on 
> GXBB, GXL, GXM, G12A, G12B and SM1 SoCs
> and you found some regressions, or lacking features.
>
> Neil

Hi Neil,

Thanks for your feedback.

I'll include the recently merged OSD2 support in the next revision and 
rebase the series on drm-misc-next.

The existing RDMA implementation was accidentally left in the series. 
I'll remove the obsolete code in the next revision.

The RDMA interrupt only indicates that an RDMA operation has completed. 
In theory, it should also be possible to determine completion by polling 
the corresponding status register. I'll look into this to maintain 
compatibility with older DTBs that don't provide the RDMA interrupt.

Regarding testing, I've tested the OSD and video MIF, AFBC, scaler, and 
blend functionality on GXL, G12B, and SM1 using modetest and an AFBC 
test tool. However, these tests were limited to single-frame scenarios. 
I haven't tested the implementation in a full Linux desktop environment 
such as Armbian yet.

I'll perform additional testing on GXBB, GXM, and G12A, as well as more 
comprehensive testing in a Linux desktop environment, and include the 
results in the next revision.

Thanks, Ao


>
>>
>> Signed-off-by: Ao Xu <ao.xu@amlogic.com>
>> ---
>> Ao Xu (20):
>>        dt-bindings: display: meson-vpu: allow RDMA interrupt
>>        drm/meson: Add RDMA channel management
>>        drm/meson: Add RDMA register buffer management
>>        drm/meson: Add RDMA channel hardware configuration
>>        arm64: dts: amlogic: add RDMA interrupt to VPU nodes
>>        drm/meson: introduce VPU block definitions
>>        drm/meson: introduce VPU pipeline definitions
>>        drm/meson: add common VPU block definitions
>>        drm/meson: introduce VPU pipeline framework
>>        drm/meson: add OSD MIF block
>>        drm/meson: add OSD AFBC block
>>        drm/meson: add OSD scaler block
>>        drm/meson: add OSD blend block
>>        drm/meson: add video MIF block
>>        drm/meson: add video AFBC block
>>        drm/meson: add video scaler block
>>        drm/meson: add VPP blend blocks
>>        drm/meson: describe SoC-specific VPU pipelines
>>        drm/meson: integrate VPU pipeline with planes
>>        drm/meson: integrate VPU pipeline with CRTC
>>
>>   .../bindings/display/amlogic,meson-vpu.yaml        |  11 +-
>>   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi  |   4 +-
>>   arch/arm64/boot/dts/amlogic/meson-gx.dtsi          |   4 +-
>>   drivers/gpu/drm/meson/Makefile                     |  10 +-
>>   drivers/gpu/drm/meson/blocks/meson_block_common.h  | 240 +++++++
>>   drivers/gpu/drm/meson/blocks/meson_osd_afbc.c      | 426 ++++++++++++
>>   drivers/gpu/drm/meson/blocks/meson_osd_blend.c     |  87 +++
>>   drivers/gpu/drm/meson/blocks/meson_osd_mif.c       | 265 ++++++++
>>   drivers/gpu/drm/meson/blocks/meson_osd_scaler.c    | 254 +++++++
>>   drivers/gpu/drm/meson/blocks/meson_video_afbc.c    | 177 +++++
>>   drivers/gpu/drm/meson/blocks/meson_video_mif.c     | 233 +++++++
>>   drivers/gpu/drm/meson/blocks/meson_video_scaler.c  | 324 +++++++++
>>   drivers/gpu/drm/meson/blocks/meson_vpp_blend.c     | 143 ++++
>>   drivers/gpu/drm/meson/meson_block.h                | 135 ++++
>>   drivers/gpu/drm/meson/meson_crtc.c                 | 736 
>> ++++----------------
>>   drivers/gpu/drm/meson/meson_crtc.h                 |  12 +
>>   drivers/gpu/drm/meson/meson_drv.c                  |  98 +--
>>   drivers/gpu/drm/meson/meson_drv.h                  | 104 +--
>>   drivers/gpu/drm/meson/meson_overlay.c              | 738 
>> ++-------------------
>>   drivers/gpu/drm/meson/meson_pipeline.c             | 315 +++++++++
>>   drivers/gpu/drm/meson/meson_pipeline.h             | 113 ++++
>>   drivers/gpu/drm/meson/meson_plane.c                | 458 +++----------
>>   drivers/gpu/drm/meson/meson_rdma.c                 | 601 
>> +++++++++++++++++
>>   drivers/gpu/drm/meson/meson_rdma.h                 |  34 +-
>>   drivers/gpu/drm/meson/meson_viu.c                  |  97 ---
>>   drivers/gpu/drm/meson/meson_vpu_data.c             | 202 ++++++
>>   26 files changed, 3906 insertions(+), 1915 deletions(-)
>> ---
>> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
>> change-id: 20261218-meson-vpu-pipeline-38ded32cc133
>>
>> Best regards,
>> -- 
>> Ao Xu <ao.xu@amlogic.com>
>

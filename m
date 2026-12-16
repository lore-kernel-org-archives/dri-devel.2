Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 561DF606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=oj56UmL4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ADA2F10E846;
	Wed, 16 Dec 2026 09:50:48 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010044.outbound.protection.outlook.com [52.101.201.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C55A610E846
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:50:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=afliHzJWzsTwsNyZn8AJYsKYXhj/QNXKqfsBl6q8Po3KgF8uIbVtyo5L0WikQ6UccmrG6Zl6LY+lCOX+S0O64etg/fl1+CTxCeJ3BYsCmmPF8Q6RmM4IQ8NWGkefBMbnWOkSgqnKUV+VVDNatdstVhm/aMFbKwJKxx0CKXTYTJ1brcJ9/lsIoHMeXHQOQqlExmbMufHk2Qiz+J8jR44Tcn9wy8pCgHFiWw/0I6HfdphLIY/u6DqtEdEsc67vXvSY59WSme2Nz8xUu5yWzzKjbfNaDTyBPzlZOjrG52aOnXAUXi3vmzvErUjH4Pgd1qJDcRPU60sRLbFndL3r9uAMbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/CHtSIzh4xxGYa4KL7c63Pir7DPUTQu8RsSUkAU/gt8=;
 b=YcoyhzF/bews1mEBDGPd0bmmBlvq1rJDyXGu787tVvVcQMei8BhAyQk84wTzk+zdfwFT/cbZV/32xd9YO0I0zghFfxxj5bvvnhdsnZv9FgB5E4mu/9oHmJMfNai9LIFcD276A1SFpC9AtBnxjVA3kxzdHGOtZegzJII/AQcHtUBTo3jDJyRqzsVfq8RUzqJ5Ut+iWgE2LUnrQrDcR6qt5wG6Xg3hHtXFyO+D1iAExoL3YAkMe8NyH62NzN07YfVJP07saVozAXeUNC9jwbVFkghqLXSKi6Bgs5uVwZtOi8X6PweMqGNG66YexGW6++xfX1kIyON9NK6rI6+ZmRf8GQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/CHtSIzh4xxGYa4KL7c63Pir7DPUTQu8RsSUkAU/gt8=;
 b=oj56UmL4Pq9nJes35IH03xIsfYlfckr/uQ48GAmZbeyZvHWVU2R2uJqY0M0E+euMRZAtOi6n3gjMa3tsnznr4YWTNx2jFx7VRq40ehwx/otJ7Okoyq9rXJvdiHlUlu8jTAa8hzLCWE4nWSsEmCbZvNI+JZsaEyN+j7Iez6saX5Y=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DM4PR12MB9734.namprd12.prod.outlook.com (2603:10b6:8:225::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Wed, 16 Dec
 2026 09:50:39 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Wed, 16 Dec 2026
 09:50:39 +0000
Message-ID: <84a4af11-e687-44f5-8d84-52bc4ac3130a@amd.com>
Date: Wed, 16 Dec 2026 10:50:33 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] dma-buf: Release input fences in the unwrap merge order
 test
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
To: Wentao Liang <vulab@iscas.ac.cn>
Cc: linaro-mm-sig@lists.linaro.org, dri-devel@lists.freedesktop.org,
 linux-media@vger.kernel.org, phasta@kernel.org, sumit.semwal@linaro.org,
 linux-kernel@vger.kernel.org, Greg KH <gregkh@linuxfoundation.org>,
 Sasha Levin <sashal@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>
References: <20261103064457.1056056-1-vulab@iscas.ac.cn>
 <20261103-spiritual-archetypal-jellyfish-2f8fdd@quoll>
 <37102f95-d316-41b9-85c2-0f56051ff0a5@amd.com>
Content-Language: en-US
In-Reply-To: <37102f95-d316-41b9-85c2-0f56051ff0a5@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BL1PR13CA0141.namprd13.prod.outlook.com
 (2603:10b6:208:2bb::26) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DM4PR12MB9734:EE_
X-MS-Office365-Filtering-Correlation-Id: f2cacc9a-7a97-4afe-fee1-08df5b5a0a42
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|23010399003|1800799024|366016|4143699003|5023799004|11063799006|261009223027099003|261021121427099003|261021123027099003|18002099003|22082099003|56012099006|261102123227099003|261022075727099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: N9+Gtb3gbAziVnuIZZbvBntYS0CBMXtyBdiv6PggPNI3Pg749053KG+jQGoP7jk1qrIw4qhiexPAMiwcY8kxmrsWJCZvj+oMgTIR4hO7P3Xa9JU9Ubas9vpAutqnvXDBKBtC2idwxGY5zBpxxDeeF3s1tKmcw52TRsrB4L2J2HaYKE854VjmHaJ1MwhZOzdFhaLro9TeecGyA6IOrfK6YoqTo8eto8qm3XpfVnZfVIUTFTEasE9k3LXIwkeppIi1ZeMqd1VU4cdUZ4iXqOMbi+3j6EpMjXC6OVq2KNpRA/aNFCp+yFzMd/19TqG4VKGGd1UHFXGaMEIrHx8PlFIav6EGOHUGsSxbgYmes5XhVM0talRc0JCKbD5+boasUfWRvcqbB0Pa30ARWEGPT+sSPM82kHxfgA34bxcer2d+PyMBraEPtsyPiaDq63MfmYPKd1bRZHQ2HHt+6KfNCXH02Do1plCqc5Pbi0TTLzBIGQjTkUvmdm0L5XXUptkfLzt0MD1KDjTgRPw2/4ckdMs9mXK3XufFn/lOEs4v8meVh0LUrJcvpDJCuh1PuE0y1GW8lTJFUeJ6lAQEy3mY9Uq0K6t3Z+HUWpLlkpuqqEUKeaqxW63Vyg0yU59auZ4amyHsYauQ+RxsxHxd/e/GakGjR1vbzKaMMQaWhI53s5SufG0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(4143699003)(5023799004)(11063799006)(261009223027099003)(261021121427099003)(261021123027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dE9SZHZXZzJ4RG5wN0NkQ2tabkZMYnJXck1yYTRrQ3p6eGwvTzM3ZDZwcStv?=
 =?utf-8?B?U1ovY3BGMHBwQ2ZnUHF1MTA5WGNzaVJDTlpQTTRNaGhuKzZMQTcvaHFLcHBm?=
 =?utf-8?B?UEpYMFRubGJHZWdUNFIxcGE2MXF2MjJCa1k4K3hacEp1WTl3RnF5dVNzYi9E?=
 =?utf-8?B?cTdzeVBjTk9TVDk3NFh5U2dPcUVDeFQ1Sk4yZ2Uxa0ZOTkNZL0N6NUxTRFRR?=
 =?utf-8?B?Z2o4ak1XaGVTOGhzOW5IVG1vamdQTlR3bjNvM3Z4c25WbTFFdmdlTEhZaVp3?=
 =?utf-8?B?V054ZlJvWWxaK1Q5bjdldWdmSC80ZkFJMThhL2NwQ3ZPT1JEZUkxcFIzUFVo?=
 =?utf-8?B?VmVSSEYyUWdyMFFiR3dUREN1TnhFU3RmUkFud3BFTVVvRTZWNjB6ZFNmeDlm?=
 =?utf-8?B?YXpneFpENzBRMTd5S2NJeWhldGsrbkdqZm4wN3NaaHQveFB3bk92YkhHaFlJ?=
 =?utf-8?B?QUJFdTJWbWRSeGpHWThPZnlzZSs3WE9TR3pXOWtpNDhOblF3d0RhZXJKRkhO?=
 =?utf-8?B?RTVBQ2FIVmlPUVZIcGk3VXMxbzdWSFpsdm9ub3MxVFNMUllSRnJlQ29wSGdG?=
 =?utf-8?B?NFl6RDNmeG1nbzAyZ3JhUjdxVGpnSWlwcHp1aGJMTFZ4SFFFSHRRL2tSZTRq?=
 =?utf-8?B?TnhwajhIcFdDNnp4d2hvNzB0QnJKVzZCQm9oY05yYkJ2U0FNU0lPdkpEU1U5?=
 =?utf-8?B?S0l2N0MzdXhBcCtBc1F2MHRpKzJ1d1lYNEJrQTA2R3lJQ0RDSjFJYmNBTjlx?=
 =?utf-8?B?QkluUGpHNmNXL2RiMTZYQzZoYVI5ZVRnLzZFbXFqWU0yWGFWV0RLR0pFbDRS?=
 =?utf-8?B?WU4rUTlmTE1yOXA5cEMzWE5sWXk5Yit4Q01jUER6MFhPRVY4OGJBbHVHUllu?=
 =?utf-8?B?amZvb2xxemk0bUUyR3g3RlZ6MWFNT2lHekV1cGN1NmF0bGp2cUpleUgvMk5W?=
 =?utf-8?B?MGdYOVlVUnFXdVl1QmgxTW1Kbnlhd3EycWU5elhXaGxLYjVHTXFtZktEYlFK?=
 =?utf-8?B?NnZvMklGQm56RjlnTjg0Q0NYbENsd0xYcDliTTBpT2hFbFZVbGF5Q1UvRWZL?=
 =?utf-8?B?STVYVmxmRWlDMXhZa0l5Rkh1cW4zREVvTWlWRTdYaVM5Yk56ZGVUUzdhVzln?=
 =?utf-8?B?c21jajlDU0dtRzExaFc2ZDhRL2dmMDZyM0ZoRVdlNDBlOTNtMVlDMkZOWUxw?=
 =?utf-8?B?NVhiUy9YU284U2F4NGxvT0pzTTJ1Ri9tbFhRVWRtNmM4V0Q3Rk9TclBpdFh4?=
 =?utf-8?B?TGZLU3JnZzhSVGdMMnRCVlZweUdsZFBpck1ZZ0RSZXFqMm9KUFlxVkVZUFhq?=
 =?utf-8?B?TTBTakZFbzlsMHlTV3Q1T0c0ai81bkVGeTRsdDhRcmNYNU5waVNUY1FFaTI0?=
 =?utf-8?B?dFZYSVdQSzFhcHhib2RGTVJrcFBsSE8xYVM2U2RpcnNLc1hBNDVZYmRjTFRI?=
 =?utf-8?B?U1Byczh0T2Z6d2pmbS9NOVh2VUgvTjZjSVBBWURDZERYRXdhdnFkSUtIUUs1?=
 =?utf-8?B?ZzExbWJGMkFZWnZZUzhRUnZLbTdEaEpkNmxnc3J1TXFOckgrM3hDeWIyaW13?=
 =?utf-8?B?NzdFS2dmUVhoWXAwdVFrU0pyam81N29pT1FoSnFvZEJLUW1YeFFKaUFkUDl1?=
 =?utf-8?B?dkN4V2ZyS0NDV0xDcmhsOFJVNHF6ZGVyNGFQNGlRS0hkWEd5ZVRNNnEvcitU?=
 =?utf-8?B?eG5tU3BpcHJXOFM5WG9CRFY2RlYxbkhSZVVRZE1WNzAzbUVnQnRPUHd0YWNX?=
 =?utf-8?B?NTk1Ukxtb2VpaUJDK2NrTGtUam1KY20zdXZBdjltN0wwTVBMV0x0bm1VRldo?=
 =?utf-8?B?U3JQZFBQR1dKT1JJOGJYMnphY0J5b09Fc08rcFpDYkgraUMvaUJ3bDIrd3cz?=
 =?utf-8?B?K3VRYlFVei9pSXBXbmNBdU8yTVlWVHR1K3JVV3Ruc0dSM0x1bFNTUWdQOENL?=
 =?utf-8?B?TkVGMUJ5Q3EyOVQwV1ZjbkE0MW1oV0IvOTE1MDJLV2hWOVR2STRWb3duTnRR?=
 =?utf-8?B?cDJveG1CRG1hL3ZvQW0wZWYrL2wrRWVKZExLVDk5WkdWZVNIMFd6YXlMTmNJ?=
 =?utf-8?B?d0dSbktVSEs2OTk3OUNqRDNVWHBYQUd6QUtTOGhMM1FsVXpzSGNROUpIYzZ5?=
 =?utf-8?B?d2tXYmxBRlVZRC9sTDZvM09VdFphUUYreXQ4V2FSVzRqWEx6US9hczcwekxq?=
 =?utf-8?B?Rm9LWHVQdlozRTd3N2lIaC9BSTdXYUYzcnBEVE9hSE4xMnQyTUc5eEJjNk1j?=
 =?utf-8?B?TTlSQ0c4WHdKdWd2dFZxZTBBaFcwcFZBbUorNUlkbCtGOS9jL0F1Y1p5c1lW?=
 =?utf-8?Q?RPPDxksgFwVpU5eyZ0?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f2cacc9a-7a97-4afe-fee1-08df5b5a0a42
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:50:38.9761 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: akwXZDzb43ykO2b2cJpsTan6jK7SrcaB7hYaGgK2y89x8KvDkc0F67Xdlb0YcAcK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB9734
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/3/26 09:18, Christian König wrote:
> On 11/3/26 08:27, Krzysztof Kozlowski wrote:
>>
>> On Tue, 03 Nov 2026 06:44:57 +0000, Wentao Liang wrote:
>>> The merge order test creates an array and a chain as inputs to
>>> dma_fence_unwrap_merge(). The merge takes references to the underlying
>>> fences but does not consume the input containers. The success path only
>>> puts the merged result, leaking both the input array and the outer chain,
>>> which owns the inner chain.
>>>
>>> Put the outer chain after checking the merged result and fall through to
>>> the existing array cleanup on success as well as failure.
>>>
>>> The dma-buf-fence-unwrap KUnit suite passes all 11 tests under UML.
>>>
> 
>>> Fixes: b1cce631e61f ("dma-buf: add selftest for fence order after merge")
>>> Cc: stable@vger.kernel.org
> 
> Completely agree to what Krzysztof wrote below, but additionally a <256 byte memory leak in a non-production unit test is not something I would consider relevant for backporting.
> 
> Unless Greg or Sasha have different opinions please don't automatically send everything with CC stable@vger.kernel.org.

I took the time today to go over the patch once more, test and validated it.

Even if the approach is questionable this is indeed a valid cleanup, I just dropped the Fixes and CC stable tag and pushed the result to drm-misc-next.

Regards,
Christian.

> 
> Regards,
> Christian.
> 
>>> Assisted-by: DeepSeek-V4.1-Flash and OpenAI Codex
>>> Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
>>> ---
>>>  drivers/dma-buf/st-dma-fence-unwrap.c | 2 +-
>>>  1 file changed, 1 insertion(+), 1 deletion(-)
>>>
>>
>>
>>
>> Multiple things here:
>> 1. Your team ignored completely previous feedback. Multiple times.
>>
>> 2. You use multiple identities with this email, thus I doubt
>>    that we speak with an actual person.
>>
>> 3. Your bot does not even bother running checkpatch, right?
>>
>> 4. Nothing of this was reproduced nor tested.
>>
>> 5. Finally, the same feedback:
>> You sent multiple independent patches, to multiple independent
>> subsystems. The amount of these patches clearly suggest this was
>> AI generated and most likely not tested.
>>
>> More importantly, you sent all this work without properly organizing
>> relevant patches into patchsets. This makes reviewing difficult
>> and might cause multiple reviewers to address the same issue.
>> Replying to the entire set is impossible and requires handling each
>> patch independently, instead of applying or discarding the set.
>> Maintainers also won't see the bigger picture of your work. Quite
>> worrying.
>>
>> This is on the verge of hostile patch: bomb us with so many
>> contributions, we won't be able to handle them in efficient manner,
>> like responding ONCE to ask you to slow down.  Considering all this
>> is untested and LLM generated, I have even more doubts whether this
>> should be considered for review.
>>
>> Please read kernel documentation BEFORE posting more work. It will
>> explain you how to identify subsystems, how to organize your work per
>> subsystem (so a patchset grouping multiple patches with a short cover
>> letter), how to document usage of LLM and what you should not do
>> if this was posted in a good faith.
>>
>> Best regards,
>> Krzysztof
>>
>>
>>
>>
> 


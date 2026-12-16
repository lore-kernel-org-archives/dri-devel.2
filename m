Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F40606A68C
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dvwG9Ddc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0764B112900;
	Wed, 16 Dec 2026 13:48:23 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011017.outbound.protection.outlook.com [52.101.52.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C44B4112900;
 Wed, 16 Dec 2026 13:48:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w3EL0E4nejOdGZPIYgbATxK11Nu7EF+9HByy30VBUHqHRr0k+c2j0cJRVCmLKAsBhNK5of9cgugle0QepXLc/12xVyK32/ZW6V2/omlrw66n4+VetY/pQqMagyyAHUp+2xPFqB3TlitElNO3kRnIBRNi7lJ6T682MzQY23oC9aTaUbByv0kUOE3rm2/iDJcpDPySA1jspdKST7/MftvBqBq7Dgq3USX6KIdozY7XzcxyKsZvJdUwZ0sFYovyaITw0wFlT28Jlb3p+QE78xu7Bd7qh38VntJ+AugIsWsqSGdJfMzjb5fSICEmWKu2ysXTZsHmHXoWZVQY6g1iL5h4ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MYzFkAunjCp61IkXSSZJErMpWRCrem7ZBArh320SCvo=;
 b=L0eODQdin96hXJ4bpeyBTKaer0+M+xIVEZArSuRUBpfhNIf1dkjMx/6YQbb/YunQxCZ5mw5tkvvxyGmOwJSXcR6op+VBUDJualWrMDPEtRXr0vuHVOW43Bsd4kM1CqTlrUVFk7A5BFVS45xg9rWiVLDoH8v3fAk6poEF/bGkuML6TgC/NHLNni4DANiPgX6i/xdB7W/rtQ+TIkfvofDfRXXW80PjFq5iGQj48hD5LtNHeEJ7iOxeAqc2sJUeEn2SP8vnHOLYm1QFDe2oPiALV9uh2z9T8FC8PA4Uj+3cz6ndAwLCLyV8qCIecGwFGdCNhOzkz2utX2S7GKRdNc9MVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MYzFkAunjCp61IkXSSZJErMpWRCrem7ZBArh320SCvo=;
 b=dvwG9DdckpZzrjZMwyG6CiLHJPsRqlmZHxT9c1Hv64bsECZyuSf7ZwtvkqHZGnBxpCU9UYsYKE7VySY0cXoP8/tlTjy4iF7o0c4DWbduTv2rqcNh7QdEMywi+tSL0Syiahio8TohB7kmVsJgktKxkEaDj68SAFVOFvEQw9BkaBk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by SA1PR12MB6798.namprd12.prod.outlook.com (2603:10b6:806:25a::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 13:48:12 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Wed, 16 Dec 2026
 13:48:11 +0000
Message-ID: <68d2d773-d3fc-4488-8a5c-f9522d548f87@amd.com>
Date: Wed, 16 Dec 2026 14:48:06 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/7] dma-buf/sync-file: Allow split
 allocation/initialization
To: rob.clark@oss.qualcomm.com
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 freedreno@lists.freedesktop.org, Jiwoo Kim <arpe1618@gmail.com>,
 Connor Abbott <cwabbott0@gmail.com>, Sumit Semwal <sumit.semwal@linaro.org>,
 Philipp Stanner <phasta@kernel.org>,
 "open list:SYNC FILE FRAMEWORK" <linux-media@vger.kernel.org>,
 "moderated list:DMA BUFFER SHARING FRAMEWORK"
 <linaro-mm-sig@lists.linaro.org>, open list <linux-kernel@vger.kernel.org>
References: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
 <20261215223743.233144-3-robin.clark@oss.qualcomm.com>
 <0305af8e-cb6c-4c06-93a0-4e63b84e14a6@amd.com>
 <CACSVV01K_OLNsTrt1W_yRnUvjMFoUWwF8O=st0yG=dxXefOr8g@mail.gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <CACSVV01K_OLNsTrt1W_yRnUvjMFoUWwF8O=st0yG=dxXefOr8g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR2P281CA0168.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:99::17) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|SA1PR12MB6798:EE_
X-MS-Office365-Filtering-Correlation-Id: 32868b05-d4ba-405f-5131-08df5b7b395b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|7416014|22082099003|18002099003|10067099003|261102123227099003|261021123027099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261102130727099003|261028144727099003|261009223027099003|56012099006|6133799003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: dysGM+2NzaG11LbHBSoyaj+RSJfEzqFNhylwPN84XU6I9o8TKdAW5iywsPYvSHmRrwBU90I65a+/hdKC58ebGzvIJg5MaH8o8FtXl6F6OmtZoU3K/UgfFaBtTjU7vW7DdvyLO3qYfzKlt33UF7nGJbH/889QbdmDyD4VJp5V19opn2iQXeLNaVWWjc0IXuTbASTZl3Nk67pMQhDaMDj820TTCLUCLm5NSP0h+ylpYfVkl+o3MqG+7q3CP8BzQi8TzX3vk/Po4WUEwGXWa5Tq3Exqjf1MI1pkosuXZ65eK6aDtoitaql9UQtR2Idas0sdBfCsbHw2CC6d7Lngw3bDBcQobax2kximKXg2oDClxRfAdjq5TifPrnyPYolYehMV9Ss/YxHlvXOKwa3yPiZ9zbK80Iq51KFFXqYcnoF6qhMzETKlO5Vcgt58XvuWy9LUr9qCrUuLMOayYVN5HRrx1GUjHkPRB2gMaXaA9bFm0N1gSfHSU+f6Fubn8SptDcK1hqzdr1ufHWVy/HDI2J8/fpVEUdvvVRziVep1y9+Sk0LkJqrhMXFdxtOusMq47mCUsxZZTXSdnv9lIvez1XC75SkM7T2TZL0UsVVXxtO9rQvhr02303TFZriG2mBjIvjsrY0EKdfVooNHzKTB35E5UokbKKAWQPXRrhtlKLgU0NY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(7416014)(22082099003)(18002099003)(10067099003)(261102123227099003)(261021123027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261102130727099003)(261028144727099003)(261009223027099003)(56012099006)(6133799003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YUhpcVpmaW12R2laaklSSmZ2UlY1M3BRbWRpdzU2YzhHVWlqS3o5MG5XZTZL?=
 =?utf-8?B?RVZqSTVxVHh2elNXV05VbFVpTXRkNjJMUThsV3pLQ2RVdUptcGdreVN5TG5i?=
 =?utf-8?B?N3pDeVdISWFPTVdTNUFzRFc1ek43NHZTOVJuRHcvR0hiWlAzdEtDNElORWZr?=
 =?utf-8?B?cVVtSUNGd3N5SVBhRDdBZzl6RmRza3NxTVZxWWpQN1hWVXIwOVRuKyttMExr?=
 =?utf-8?B?VW1LT2l4a0Zzb09qZDRreTRDaERXclhNbFdnNnVVRmQrdFE1TnVRaWVLV003?=
 =?utf-8?B?WWlBOG5IOVlCK0NaVGgrMVl3T1hBSUc1aGtVUjJqV2FEY2o5cTFDd2Y4SFhM?=
 =?utf-8?B?LzVDSnhrdXdMcWtCMkdRS1hlUmpQWWhaQ1VxNkRLVEtVbUJHQ29JNFdQZCtO?=
 =?utf-8?B?UENmbkh6ZEZqQWo4V001ek9wT1NZdmliNkxwMEFBWW4ya2Rqclo1ZkhnQmF3?=
 =?utf-8?B?Vis3QU5KUUJLQzNuZkY4QnFHRUx4WldKTU1USkc1dE91WkkvMjJBdlJJOXFr?=
 =?utf-8?B?dE43akdxUDNqZ1A0SGhLMVNiN0RqWjg4cERtRXY4Z1dYR1psdEFJWkRhcTlL?=
 =?utf-8?B?b1JLU3dmNW8xUm0wL1cwUkRFUWJ5UFZKeUhwSFp1eWhCYVFzUmtMTXdlU2Er?=
 =?utf-8?B?Qy9vMXFKVGsyVHRYWGVYVEpJN0tCL2VaM3dXUmRQR3JVWUhkSWw1ZXErS1d5?=
 =?utf-8?B?UU0zWkhwN2UzamxWL0xac1ZpMko1d0pScXppeTd3OHpVektEb3AvRXg0amtL?=
 =?utf-8?B?cyszS3BDbHhpazJyTm5BNHhBTVh4UEtVK1Y0V0dESGFBYnh3MitrU1FrN2Yv?=
 =?utf-8?B?RjdVRVBTTlRCcVZCczdreGFNN2hGVzhYVXhRVkFzaWxZcWkyQ1RBVUlGZmxr?=
 =?utf-8?B?M2d2UlZuRkovU1JwZkQyRWJrTUdiSHQyQ0hWYU9kUzZobjE1dU03b0pjdUpU?=
 =?utf-8?B?cHhmbWRIMWFRMnU2alEvdWZ5bHNRZ0FXNnYyenlXdktSbmdOaWZVZHk0OVRm?=
 =?utf-8?B?VE5RUEVtbG9YbVpNMFRzU1d1ZDAvSnBKVEN0NFM4ZHpmRnJNNFFOdUV1K2VB?=
 =?utf-8?B?K3Q0blh5WVBGWWxNMjBWVGphUW9wSUdVVUltTis4c0xNNWxTMFVxTzE5SmZl?=
 =?utf-8?B?ODgzUUc2L0IxQlRvQWtqOFQ4RTBhVVhkWUFUNnVTMlVDWStYL2pxMEp3ayt5?=
 =?utf-8?B?NmtXYnEvS2x1amFvSGFSMGh5T2hXSGpvR2ZBUUpwdlk5clZDN1RHSGE3K0VE?=
 =?utf-8?B?cUF2SEl6cHhET21LQ2NNZ3FaSDdVU0lrVU5VWVJyZEcwdnpIMXF3TTF0Z3BI?=
 =?utf-8?B?c1FHcnlNZzZPdzdnUlJzYjl1YmdBeXN4c1ppZUpOQ1VqZ1QvZnkwamhod3BC?=
 =?utf-8?B?ZjRXN2ZkTXUyalhSY1UyRkpBNWlPZDRvQWxJdDF4T1dpd0VJTkhBS1ZGaGFN?=
 =?utf-8?B?MjExdXR1eldldnJ6M0RiUDF3RThkZHZyMUZGVHRIQlErUEF4TWoxY3pGWGVO?=
 =?utf-8?B?a3dDelRnRTJBTDBSc25wQ3hUZU5GUm5ReUczRTQramJBNDdTaE16MVl6VWVV?=
 =?utf-8?B?NVBDWUVtUkhiRFdiRTAyUkRtRFF0UG5QY1ZtN1lzUVJhTVRKVSt1OGJiL1Iz?=
 =?utf-8?B?UHRSVTk4MTZ5SWUwcTYwdmtYejNndTl0ZWdnYlE2TjRvR29wSHpVcjM1WG1m?=
 =?utf-8?B?TGhRQS9NOGxYQUI2QUNWOElMVkhDMTNUOFVoWjBkSGczS0dHamZqOWs4UXBC?=
 =?utf-8?B?SFdWU1g5ZHY4ZEllcTJCOUdpM0grbW11K2VhWDI1Y0lqcXpMSW5pelgrWStF?=
 =?utf-8?B?T0llMWVMR0V5WEFxK2t5aG9MK0NUR2N6NkYzc09KdVQzSDRIdE5hbk1uVzBG?=
 =?utf-8?B?dDZBS0ovdXlCUDZzaWVZOVNJSWQxRVkweDZ6b25SL3RyemJWcVVha1dKeTQw?=
 =?utf-8?B?dUNXdkw4Mjh1WmdqNndwODJBdG9wUC9ObHlpMXN2YmZJZUd3azRVUkhkQnM2?=
 =?utf-8?B?dkJZVVlmT08rbzF3dmZIbFZtaTgwTFEzU2xFRHlveWE4cVEwSWpSQ25VanFD?=
 =?utf-8?B?blZXbFl6L2ltck93ZEdwdTlpLzlDMDUrVWVkVTB5cnZtanZEdURiVWI3N3dr?=
 =?utf-8?B?NXdjNERUTjNTM0pCcVo3MERQcTdOdFE5a0N0K20zbWg5ZGl0a0JtS2l5RWZq?=
 =?utf-8?B?NEVkbTFFcVVzMFBvb3NIeDBEQWFaTVNwdmpsbE5pbWR3Tyt3UlZkRk1jNnZH?=
 =?utf-8?B?R0VvTFJKcndUVEhLczNZRTZ3VEhmc0lQYS9KZVQ4cm5CdTAra1ZJZkdHTDJS?=
 =?utf-8?Q?LTWzzZBoo4y9o9Ri2M?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 32868b05-d4ba-405f-5131-08df5b7b395b
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 13:48:11.2862 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4rvZ21TRN9c7E2m6NduvbD5U8S0joNux/7+g1VQ4l9bmeC9VK3oLiDDJPkJG7Dy+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6798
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

On 12/16/26 14:09, Rob Clark wrote:
> On Wed, Dec 16, 2026 at 2:25 AM Christian König
> <christian.koenig@amd.com> wrote:
>>
>> On 12/15/26 23:37, Rob Clark wrote:
>>> In some cases, such as drivers utilizing drm/sched, we'd like to move
>>> all potential failure points ahead of drm_sched_job_arm(), which is
>>> supposed to be beyond the last point of failure.
>>>
>>> Enable this by exposing the existing sync_file_alloc(), which can fail,
>>> and adding sync_file_init() which cannot fail.
>>
>> Yeah that is one of the reasons why pretty much nobody is using sync_files any more, that was not well designed from the beginning.
>>
>> You need a rather complicated dance in your driver of get_unused_fd_flags(), sync_file_alloc(), submission, sync_file_init(), fd_install() plus all the necessary cleanup if anything goes wrong.
> 
> The fd part is already covered, the only missing part is this
> sync_file bit.  Which is trivial enough that I'm a bit surprised no
> one has done it yet ;-)

Well I can't count how often we got this dance with the file descriptor wrong, but if you already have that then I won't block this.

> 
>> I strongly suggest to use a drm_syncobj for the command submission and the later calling DRM_IOCTL_SYNCOBJ_HANDLE_TO_FD with DRM_SYNCOBJ_HANDLE_TO_FD_FLAGS_EXPORT_SYNC_FILE instead.
>>
>> If you need to get this working cleanly because of some legacy userspace driver stack then I'm ok with it, but I would rather like to avoid the additional complexity.
> 
> It's already in the uabi (both sync_file and syncobj).

Ok in this case feel free to add my Reviewed-by: Christian König <christian.koenig@amd.com> to the patch.

I would prefer upstreaming through drm-misc-next, but if you say that this causes trouble for you using the msm-next branch is fine for this patch set as well I think. There isn't much potential for a merge conflict.

Regards,
Christian.

> 
> BR,
> -R
> 
>> Regards,
>> Christian.
>>
>>>
>>> Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
>>> ---
>>>  drivers/dma-buf/sync_file.c | 30 ++++++++++++++++++++++++++++--
>>>  include/linux/sync_file.h   |  2 ++
>>>  2 files changed, 30 insertions(+), 2 deletions(-)
>>>
>>> diff --git a/drivers/dma-buf/sync_file.c b/drivers/dma-buf/sync_file.c
>>> index 2166bbdf7e4a..18244bb68914 100644
>>> --- a/drivers/dma-buf/sync_file.c
>>> +++ b/drivers/dma-buf/sync_file.c
>>> @@ -20,7 +20,17 @@
>>>
>>>  static const struct file_operations sync_file_fops;
>>>
>>> -static struct sync_file *sync_file_alloc(void)
>>> +/**
>>> + * sync_file_alloc() - create an uninitialized sync_file
>>> + *
>>> + * Creates an uninitialized sync_file.  The sync_file must be initialized
>>> + * with sync_file_init() before it is exposed to userspace.
>>> + *
>>> + * This is useful for drivers that need to move potential failure points
>>> + * to prior to arming a fence, as the allocation step can fail, but
>>> + * sync_file_init() will not.
>>> + */
>>> +struct sync_file *sync_file_alloc(void)
>>>  {
>>>       struct sync_file *sync_file;
>>>
>>> @@ -43,6 +53,22 @@ static struct sync_file *sync_file_alloc(void)
>>>       kfree(sync_file);
>>>       return NULL;
>>>  }
>>> +EXPORT_SYMBOL(sync_file_alloc);
>>> +
>>> +/**
>>> + * sync_file_init() - initialize a previous allocated sync_file
>>> + * @sync_file:       previously allocated, but unintialized sync_file
>>> + * @fence:   fence to add to the sync_fence
>>> + *
>>> + * An unitialized sync_file created with sync_file_alloc() must be initialized
>>> + * with sync_file_init().
>>> + */
>>> +void sync_file_init(struct sync_file *sync_file, struct dma_fence *fence)
>>> +{
>>> +     WARN_ON(sync_file->fence);
>>> +     sync_file->fence = dma_fence_get(fence);
>>> +}
>>> +EXPORT_SYMBOL(sync_file_init);
>>>
>>>  static void fence_check_cb_func(struct dma_fence *f, struct dma_fence_cb *cb)
>>>  {
>>> @@ -70,7 +96,7 @@ struct sync_file *sync_file_create(struct dma_fence *fence)
>>>       if (!sync_file)
>>>               return NULL;
>>>
>>> -     sync_file->fence = dma_fence_get(fence);
>>> +     sync_file_init(sync_file, fence);
>>>
>>>       return sync_file;
>>>  }
>>> diff --git a/include/linux/sync_file.h b/include/linux/sync_file.h
>>> index 790ca021203a..da0ab3dc1d1b 100644
>>> --- a/include/linux/sync_file.h
>>> +++ b/include/linux/sync_file.h
>>> @@ -55,6 +55,8 @@ struct sync_file {
>>>
>>>  #define POLL_ENABLED 0
>>>
>>> +struct sync_file *sync_file_alloc(void);
>>> +void sync_file_init(struct sync_file *sync_file, struct dma_fence *fence);
>>>  struct sync_file *sync_file_create(struct dma_fence *fence);
>>>  struct dma_fence *sync_file_get_fence(int fd);
>>>  char *sync_file_get_name(struct sync_file *sync_file, char *buf, int len);
>>


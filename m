Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4AD6606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 12:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VuCpYUCK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 56D1810E900;
	Wed, 16 Dec 2026 12:32:23 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010051.outbound.protection.outlook.com [52.101.61.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F25CF112843
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 12:32:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HS4Uj46DYNQwTQXEDa0r44XAVZLYNyydOcNvKzevOLP0erKT22VxhUzdGH3piGwGKDCu6WKEm62Ap+DHttnr0C/dFggL/GAiIHgWVoPvXZve2D3z7wSKJfvwFFFYuOYrB4Iy6NFUxkZouSBjTaDQypjDEqDM6pG7G2s14+vPPfGq9MiQmVQPDEizvbig/sDhtFVVPdi4DEjHxkafpBrEROe1T0kfCUi0JTldyMeJNhS6AXkkDNlrKFxEL31crHuO7+bFiN01P4JJPALKNdS0piTtj0paRzM+AApgetLbUxkpwfxTNCq+FLo8qmjXyQ4dAw/ICWt5n8Jk3Xw9AoBRIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=D9o3ZOFNUWlzS2HpKjr0+lHPg2y95JxvN+RWbUfid4E=;
 b=VddG6ph/5Pkm/x7c0c4VlgqKg6SC3VVOLk7TuPi1xeAB7E7Bt18WlzqB83lFXgOA2ArsKDS71zQYTQUf0ZN7MFYMwa0bOCeGyR0p4rL4pNC8LQXBdzUHoYl46tOdNCeX0hyFEx1AZCWotB1izF4h9R4p9NWop6X+imwjjBd9+7e1anpI0jndxsecGIwZ1CzWdThuazRcZChDHZZVacvrAW72I/ZrqfJsPoVcF/2ssyf+oURqjImcsg6LLyHkXG6uMXBLpNu07BFy8Jjg6hMPwKK+52Zj/40TqWWWc5GIRG6BdaBgAjf9nboMewltcxNXAOHI9z3NqwfMFa3hKdmdRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=D9o3ZOFNUWlzS2HpKjr0+lHPg2y95JxvN+RWbUfid4E=;
 b=VuCpYUCK+rVgTXWsOyGJ/PgpqzyvQ/2oBNbnm5GEzh/JS8OHJjRLLrm/HnKs8Ux04WSo1PytoUq+t0wII0byrF9sbnzFtb+mWtQYdPRtXrCgk5s71uAuI7SpcY+Dt7gbK+ioOIsFA390xDSieKxGsP20Bo4Zu7AdAhnxiw6/A7c=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DS0PR12MB999311.namprd12.prod.outlook.com (2603:10b6:8:42c::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 12:32:09 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Wed, 16 Dec 2026
 12:32:09 +0000
Message-ID: <7b9658b4-b896-474d-a908-36ca68897055@amd.com>
Date: Wed, 16 Dec 2026 13:32:03 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm: Release the previous file owner from an RCU callback
To: Tvrtko Ursulin <tursulin@ursulin.net>,
 Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Emil Velikov <emil.l.velikov@gmail.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, dri-devel@lists.freedesktop.org
References: <20261215-feat-drm-file-pid-rcu-v1-1-16ab249a68ef@linux.dev>
 <ca707851-b8d0-45cd-907e-848f88ab5431@ursulin.net>
 <20261216020530.2724046-1-qiliang.yuan@linux.dev>
 <7cab5f8a-beac-4c3d-b844-a73dfeb112e5@ursulin.net>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <7cab5f8a-beac-4c3d-b844-a73dfeb112e5@ursulin.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BL8PEPF00000086.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:20f:fc04::6cc) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DS0PR12MB999311:EE_
X-MS-Office365-Filtering-Correlation-Id: d9588f6e-41d5-4a6d-0cc3-08df5b709a23
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|7416014|5023799004|56012099006|11063799006|4143699003|261009223027099003|22082099003|18002099003|261026121527099003|261102123227099003|261021121427099003|261022105027099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: oyNockdKn6dVaWPHHeQnd0xpMhTdvRtATlVOLBfiaw1n6RorzKIzD9CqpjKCcCUjY6mAyU5M7Kx1qIOlVglX1ofy3advRNEjp/IAX9gFE6y+nqV7RXh3bS96eVW1ryc3iQBB9LFFyPtzA3kGed6JuAxavT+L8LvYmsyClAGUBn8cYbnWDU+KHFSlH+s4+pAPBc9HXptQU/9gz6wFp29WszCN1LR1ihBvYB4uKV9j12+NA3HptSVdPDjC0+rsXFVGfK6Av3SNVm9PUc6dURfGroi7g3nnNj5lLHeo5sXgXipYqzozGq6Mkwi/8sB8u+gbmZ8QgyYWoznTwFPTRZnsLCo3Yv4hV1oADszdeSMs/rDThbb2oA59TkYlpf1kmjGBWKhNhl7eG0G2fWdMv/TTqYQ/pZC7K29ujUnV+cFH2BX4XWvRcT0giNMTcQNUBIwZiXcr6TTr1hePgIFUm9odivVZghLRvIDHy8HIVqhP9gy0xiuh5WWkpvCtr9vFu6t/wxyvJXDFOdm/TTp0i5UND9oTLew5asauOheMcYGuDl/wdt9tV2hv9cQgjSaE/GszMZgSIjUgfB+52CYf1LBa+BM2yiZGeFshhbK5U4syAx+WSL3VqGOO16zYc2VjAEI7
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(7416014)(5023799004)(56012099006)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261026121527099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?THFCT2Fna0UvaTJUZ2JtZUxZT3VxbXVyeXA2RGM5UDR6MXRhNU5Td25wUkJr?=
 =?utf-8?B?QXhkcEl1UjlYOThWU21kVXhkR2pPQVB4TEhYZVhKNW9Vb3QyRytLK0lMb0Rv?=
 =?utf-8?B?OVZSdlk5MlhDYktPR1RBMGhmZHYwT2lLa3lpVERocDg3SW9vSU83MHFOb09m?=
 =?utf-8?B?MVR2cnVWcldsb1czeVRpdUZDRFNMS2dmQnNNYS8xNUlEZkVwMWcwcTRsem55?=
 =?utf-8?B?WDVXbm9OcEI5MnpLTitLbjc0V2FiSkI5Rml0YkJVYkxVNFdUWUIzRnNENWV2?=
 =?utf-8?B?WUc5TlNUR1RER2p5N3lGUGNxVDRmZkNPcWNFQ2J5STlHUGMvR0M4QUNLNUpG?=
 =?utf-8?B?VFlvdUZicGN0S0NjLzVENWg3bWJWT0ZVbnc3clBDdld5QW1qaE0wNHo1U3cw?=
 =?utf-8?B?V1hoU3FweGdkckZRMWk2RHVZTWNQTDJLWG1zSllYK2hRSVBtSnpaa3BzcXNU?=
 =?utf-8?B?LzM1dWhIUExpL2ZlSDBxS04yblNLQnhLdjlZNDNwTllBV3dZZDFlZkRSSm9X?=
 =?utf-8?B?VlhncG8yTllGS0djRXc2WDUvVUhSRFFNWEk2dU9Zd3UweUF1NWE2ZTMyMVFC?=
 =?utf-8?B?b0IxREs0bWJ4K1dTcVlxYkNEcG1COHduRVZTMWlSWWNrd2xZNHVnYlBoSXNn?=
 =?utf-8?B?bU5kaW11L0g1eVZpMWVLcHNvRHlCc21LbDREc1BXc1JESFJUa1B4a21UMlZZ?=
 =?utf-8?B?dXBtenlCbGlqVlducFg4bVN5Q3RZYUprZ3hZOVFuUC9ZRit1UUFJdVRRbGkx?=
 =?utf-8?B?QXozckVwUmcvZ0F0YkpCQTgrbVVUZXRweWlxUVpCNTF3YXVNMlJ5VlBaTXE5?=
 =?utf-8?B?TkFyenZXeDBGT3dvSmFqVHdoaktpdlBNM1lnQ2xEQVZSQkNNQ0VhMnVIMTRX?=
 =?utf-8?B?dXBBWXFSRDBhYlhmUUsyNkJCWmlqc2FwYllsZmYweCtsV0tsaERmNlhwZzNa?=
 =?utf-8?B?alR4d2hJSnF3TldLRWNQVjNBSndPS2t0WCsyZElwUGU2WEVMR1dOWlZOK25h?=
 =?utf-8?B?MkFnNzFrSGNFeVBXaHNTMytvTmpxOGtsSlpEeGFjRlA4ZVFSSFNaWTZ0LzJM?=
 =?utf-8?B?SCt5emFFZHRDeS8ySWNmcTFabnRwT3hzZ2VQbDVQWnpzRGJKZi82ektPa0lI?=
 =?utf-8?B?eEcxRE5DS0Z0VTBPOXFESWFuOHVYOUpPNndWaXBIaHVVc1ltaG5aaU1VNzVH?=
 =?utf-8?B?SDRmbkZPeU44alA5SzVWSFdQeDJQdDdqSzQydm81ZzZhZ3B5MkJRMEkwTW1K?=
 =?utf-8?B?N2U2MVFjQ3BLQ21zSDlqMEgzYi9paVFiOFZ4S3g3aU9wREFnYmZlNzRuZ1FF?=
 =?utf-8?B?VlZ4WXp0TmNZNy9XSFVQSUFCUElpUnJodE1DRERKb1A2d0tsM0k1V0RCdUc0?=
 =?utf-8?B?UVpNVVRhUzUrL1hQQnN4M2IvTFNldGhsNkNYRnF3T2sxcktYZWJ3a0xPWTdG?=
 =?utf-8?B?V3pxSkZ3MUNFdDRMZ2xyY0VaZFRvMjgvdTNNY2prTnYzTzc0cUpteXZjQ2Ri?=
 =?utf-8?B?ZVJQanNkRmt6RFQ1VThlYUprV29RNlVJOEhVUmlYNDRqcjJUenlrd21pRlcv?=
 =?utf-8?B?TkpOcGxDNDRQZkk1MERLMHVudFpIa3RwMnNwcE9tQWliZlIwRjdiVjlmWUR0?=
 =?utf-8?B?ZWVnUC9Sb3NhWm5FM1NMYnJpSk1NWTQ0V1B2alY0SkdremJwSEtaRitBL0lm?=
 =?utf-8?B?SGZWcWNJRzA3ZzdWdmxxVk1tREJweXAvMG5RZWJBM2tlaU1IdW1XcGVUaHRz?=
 =?utf-8?B?ZkwybTQwNFJtbEY4dlRVUUZpbnlsNE9wR0VnWnNRS2xTb3ZEb3RTVHJDTTQ1?=
 =?utf-8?B?NEhSTk50UFUxNVhOQWhnVzR0cGNWSWZER010K1FVMVgrMG55eDZYMU8zby9O?=
 =?utf-8?B?TW1LaGcxaG5EYlY1NDFzcDI2ZlhNa2QxZnB2a20rc3l6bUZqeWtsaExHVGNk?=
 =?utf-8?B?YXdXcjJpV1N5RDJpSzh6MWNzMFc3N2xvM2lzU0szY25BQm5mM28zbVF0VGRM?=
 =?utf-8?B?d0J0dWRFK05UaVhHZThkOHZKMlc5S0xiQmdXSFcwTk12MkNraWNIUU5ydnpi?=
 =?utf-8?B?Z05zNVUrY3FhamdyQXBvanVJVzRYZzZPdFBwRG5tRGg1N3NpWVB2SG5rcUpU?=
 =?utf-8?B?SEsyOW81dkNIaGxQcnVkSlhsTmppUUJoOHdlTmsxajNDWWlQQTJKM3FYY3FW?=
 =?utf-8?B?WHZpOGMrRVllbXpmZXppaHg2WE9vZjhjaEZKbXFMMXZwdzhQbDVmSnhTRmRs?=
 =?utf-8?B?bHcvRVNRN3F0eXZIWGxFcHNWMFNudXZ3SGVyYVdybW1Bc2twdmNaQS8rM0pl?=
 =?utf-8?Q?iEnjjWgVd8vJAIdTMm?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d9588f6e-41d5-4a6d-0cc3-08df5b709a23
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:32:09.2493 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GZ3m+weBnxrOdx+/QGpVE6cPz3ZgG9syWofEybdw+2vYQprNLL1NwAn3rmSxPBSO
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB999311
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 11:21, Tvrtko Ursulin wrote:
> On 16/12/2026 02:05, Qiliang Yuan wrote:
>> On Tue, 15 Dec 2026 11:25:15 +0000, Tvrtko Ursulin wrote:
>>> I *think* I thought about the ping-ping case when writing this, but
>>> AFAIR did not think it was a realistic. Since now this proves otherwise,
>>> but sashiko is quite unhappy with the first draft of the solution, I
>>> wonder how (un)acceptable it would be to simply allow virtio-gpu to opt
>>> out from owner updates?
>>
>> Nothing in the stall is specific to virtio-gpu, it was just the device
>> in my test VM. Any render node fd used by processes in turn waits in
>> synchronize_rcu() on every owner change, whatever the driver. An opt-out
>> would have to be set driver by driver, and those drivers would then
>> show the opener rather than the current user in fdinfo and in the
>> debugfs clients list, which is what drm_file_update_pid() was added
>> to fix.
> 
> I did not realize the numbers from v1 were from a synthetic test case. What is the impact on realistic use cases? Do stacks really ping-ping ioctl to ioctl so much?

No, and the GLX specification as well as OpenCL, Cuda and ROCm even explicitly forbids such use cases.

The only reason we have pid transitions is because of X/Wayland opening the file descriptor on behalves of a client and that is completely performance uncritical.

Optimizing this is nonsense as far as I can see.

Regards,
Christian.

> 
>> v2 keeps updating the owner and addresses what Sashiko raised:
>>
>> - If the callback cannot be allocated, it falls back to
>>    synchronize_rcu() and put_pid() as before, since the owner also gates
>>    SET/DROP_MASTER without CAP_SYS_ADMIN.
>> - The allocation is charged to the memcg.
>> - The owner is re-checked under filelist_mutex, so a racing update does
>>    not queue a callback for nothing.
>>
>> v2: https://lore.kernel.org/r/20261215-feat-drm-file-pid-rcu-v2-1-9e23e6229f56@linux.dev
> 
> I'll have a look later.
> 
> Tvrtko
> 


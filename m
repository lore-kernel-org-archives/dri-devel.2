Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A11D606A681
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 02:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OCAn+e8k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 61C2710E23C;
	Mon,  7 Dec 2026 02:39:59 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012031.outbound.protection.outlook.com
 [40.93.195.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4AF7110E23C;
 Mon,  7 Dec 2026 02:39:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I9W/SyutEvT7p6v0Sr+S/YnDzOzb8oq2Zl//ppvLF6gGNiNK2YmVt0QZDGEA2NRh8zjIhdVea6gToCYBWYLqH7q8XrCr+D0rdAELG9RtO+4yWHEqmhjw6uGSqQUhJm2UjfFz+e1dNZuQC5GiyEqf+NsTVirWkF9zRjExNzv26Du+lZDWLreRNEmgNPy1Qa+15KaFnV/ZcD1Iaz4rCHOgeC0+/XckLXFh8gz1Fyz5N5z2sLuh/2LC8rln3Rn1n33w9gKuWFq6sPMh5ILodni6SdyvBeVM7VN8NFPDAy2agjjUBmzHPYp/GDjJJQuCeRPx5A7XL/dDwnbWszXfneDd7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ikVaZE3iaPeXJukioWImr4aNsuTsB+9Skxuu3Zh74nY=;
 b=mon3Q1WZkISEsFKjZ04CnTREcrdBUKIob3j/8Nral8MSU7hNKnCmcg16WxsyCrfEnBukx2yhtPwddtUoe+xa8Ek8dmD5ocaxlb6m+0DJ1HAS6lgy3R2H7aCeDOb4VxjlU+YJLPLf0I5lZ26pfI45MCA920CVK9m6EQ30ijZs9a79G4rokq3j3i6m2sFZ+Pj4xt/l5/NUcljgyOZ2qXfCwVAwBTjiropzQM+mOaJrE0dn9S58qwHqW7NEqmbocCUxaD4w25OX1MfZW6pnfEKphAtNvm0lbpe8Rn9k3THa4mGjdBPROgOiDDahWMjaExtGnP17hvPDskGH1lvYu4W42A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ikVaZE3iaPeXJukioWImr4aNsuTsB+9Skxuu3Zh74nY=;
 b=OCAn+e8kMO089Q+pDcOL0IzkqEMIWzIAvA0jqdqRzDoKKlEIp3nFXzqmuurK1FVuLdlz+evuiyFoaLnN0SThTfXIUeN5EXhyFtMg1KGqZUU5O5IZndraVeFjlHBbTIJc/ptsF+8tzLqozVQcZWV48KuLQ6Drox5XwciiZSY3PELEILrEM3Kuln0MoIxpl5/rOt8N3GHRACg0khx5hgQGi1JD2Lhfte2dld3/tEiKGzJvtpWjxyeiWmYBhMCHYIiAlQVfqEt0TXntKHo2VixXYwRANa5K0Yx6weNVu8nJ9013VZ3Mi99mW2JhmFizYGhdKF9v8oHmQJptz7ETjXdeYQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by CYYPR12MB9014.namprd12.prod.outlook.com (2603:10b6:930:bf::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 02:39:48 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 02:39:48 +0000
Message-ID: <1d74109c-cf3f-4d42-af3c-7d2cdcf10f2e@nvidia.com>
Date: Sun, 6 Dec 2026 18:39:46 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/5] gpu: nova-core: gsp: match GSP RPC replies by
 sequence, not just function
To: Eliot Courtney <ecourtney@nvidia.com>,
 Alexandre Courbot <acourbot@nvidia.com>, Danilo Krummrich <dakr@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Benno Lossin <lossin@kernel.org>,
 Gary Guo <gary@garyguo.net>
Cc: Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>,
 Zhi Wang <zhiw@nvidia.com>, nova-gpu@lists.linux.dev,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 rust-for-linux@vger.kernel.org,
 dri-devel <dri-devel-bounces@lists.freedesktop.org>
References: <20261204-r000-followups-v1-0-17164ae87e31@nvidia.com>
 <20261204-r000-followups-v1-2-17164ae87e31@nvidia.com>
 <DNE4IQT3YXN0.2HU1ZXRIH9JLP@nvidia.com>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <DNE4IQT3YXN0.2HU1ZXRIH9JLP@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY5PR17CA0046.namprd17.prod.outlook.com
 (2603:10b6:a03:1b8::14) To SA1PR12MB5614.namprd12.prod.outlook.com
 (2603:10b6:806:228::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|CYYPR12MB9014:EE_
X-MS-Office365-Filtering-Correlation-Id: 3e612167-4cc3-4103-e69b-08df540b5c22
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|10070799003|7416014|376014|18002099003|22082099003|10067099003|261021121427099003|56012099006|260925021311599003|260925022911599003|260925021911599003|261028144727099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: /EbR5ADRnjxNGqyAh7GFyIdwpy8rHyXCewGo/YZm3QNJWEz1m5x7bvbhLfgHKZZ+OrnF6uumHjDEtb0Pxi3WBzAavutLoag7cO5oO2jgOn8oQjNfuOVXtGIkqKsTPY53bJkdYhNhT273BzfYvseeo8kk7iZn+feLF3JJLoNrlL1eVZTvutuLwwgqVrOEZCKFDnFiCGF3DC96mZsZy0bzqnYfYUgU774m77A63isLB3NTP3DmVneXI10uv39ra80n6J/u9UuvmoZld/zxup/YhxgwNtyq1t1ONdQ70fQVf4CRqIQJ5skWK2x+5oKxH/QixRqq9GrMktkXV+GjT+XEGGF+4hAl7uPMBcfD/SeH2BN9o84++zO5WmnnOCGnoTvE0w6WmLcJCBjHQdcX1MIgo8UK096IjQmfw8OBy6J0jPf8qedkZe49TO2wGi0wLcTb2cR/OG/OnOYnV8LYXvyNxlSv8NOgNciBMQSz8WFVdZfCSYB4FCnvhFnZo3mDIMjVodxPQyI31WPHnV/Y1MkWnvPqwROT5+L8L/riu1y0AlFH71hY5T/huxAd5lrqXQu3Lhc7SH18Sx1YvSN3P6LUDo+8xP+VJFp/WzDe58WWXKbwdiPMe9J3ghqTvLCAnEeSyGMTUT5PLJGXnwLsDtY2pHFckQ6ZfLuiwMD7af2HLhs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR12MB5614.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(10070799003)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(261028144727099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SjhiUk9RbWl6UUR3RHZ5dkY5VnY0Mk5zRmFUM1h2Ly9QUk56Szk3OTd1MFZB?=
 =?utf-8?B?QzhNOTJJUDFacUY4cVJBcWVKOXozYk5aK0Zydnh2dmRjbm1sZjF1MWd5eGUv?=
 =?utf-8?B?TitsN1dWVVFtSTU1MzlMZjhoNmhXa3JQUnU3T0MrWWNYMVlzV2c3Rjc3K0ZQ?=
 =?utf-8?B?R0Z5Q1JIV3pVWEI4OUpPR0lQY0orL293M2Y5MHF4M1FUR2NvdUhHWjd5L2s0?=
 =?utf-8?B?R1VsZDZrYmRqeEJ1SFRjaTIzVnNiRkQwdWFodTZrUHNNVzhGejlFZDZ3RStH?=
 =?utf-8?B?L2RJWWtLR3pZdUZIRUhsQXZ1MzhFVm9GK2hHQWtHVStJbmQ4MGZHRHpiM1RZ?=
 =?utf-8?B?WGxZRFB2cHowK0hkYjVIZ2t3ZW5BcXJBeDNVd3ZSRWRObml1NFdlbjQ4ZWlr?=
 =?utf-8?B?bFFvbjZMSUFhdFJ5enpMelVjYjhTQyt6UitRQUoxYVU4YUtNUzMyclBwREZC?=
 =?utf-8?B?bTJvbk9ITGl5dVBmUklSNkF5ZG1WSnJvcFlmaVlDNldZOFpHUDhZd3VxdDRC?=
 =?utf-8?B?eTVod01CUWw1Qm9pMlg3QXFmWGRsdUtldEJPTHN0M3NGNkI0dFlYOTh0Q3lz?=
 =?utf-8?B?MmFTQVVIbHVBbFk2aWtZZnh3aG1KdjdSU1ZkbWVZWVBONkVFSk1hU1VOeEZR?=
 =?utf-8?B?dHZMWEV6QnpKc3cwWGkrakptdzJJUFRvbHdNUVdHUTl1OGVZN1lPZHVVZi94?=
 =?utf-8?B?YWd0Ylp1NWVQYnVNM2tXZDN6UjNKclNubkF3SXdQaDhQMWNWWjJUSVVtQTVD?=
 =?utf-8?B?THNGb0kvQnJtZTVKQ0ZNcWdNNXBQdmJiMXc4NnIvdFdteU50QWtxcWhHK2dK?=
 =?utf-8?B?RGtGRjU5ekpMeTlSMTZ6cWtFTnhTd3RGUWEvaFRFMzVxRHRPdm02YXd0MHEw?=
 =?utf-8?B?M2ljK1VLNTFhU2dURHNrVHdBeHcvb3lrbVprSElJUFpTbndJMmZrYVo4TXFs?=
 =?utf-8?B?NU8xVk9wTlJaMjlLUHQ0bjg5bWU1ODBIREJ1Z3J6NUNjcHkyS3ZWODhnc3Fi?=
 =?utf-8?B?RngxRFdmZGJDd0xsRzVhWGZXTklvWEhuYWtrNTZ2K2sza1p0TFQ5U25oajQw?=
 =?utf-8?B?RGQwYkU0YjAvR0NiTytNWld1ZEw4U0Z5amVSVHZuNCtrbTFpQVk1QjdoclBa?=
 =?utf-8?B?NDlMNnpBTkp1eHJBQzdDWE9mTEFSYjFvcW50WjF1SXJ2RkhMZGlsRlJrMVUr?=
 =?utf-8?B?WDEwT2hxQk5WTGhocHYyUTJPcjBoSXVzUkdTZGJLU04zZmJaZ01vREtyNXYx?=
 =?utf-8?B?N285TmE3cXQ3QUZJNnFhaGJTUUFoVExHMDE2TVlrcmlTQ0s0VkRiWkU4WDJW?=
 =?utf-8?B?S0xWTWRWTjVrT3hFcHlOdWY3ZWgzYjdZMFVSZWRLSHZTL1ZoQ1Rud0ZwZDR6?=
 =?utf-8?B?emFLTFc3RzlNMTdkQlQyT1pBSGRkOWpMVXlWaHhFblc5S1lUQjY2VW1QNC9Q?=
 =?utf-8?B?VWkyRmdTeXNTc3dHRlE4TXVlejFrc1ZvZDJrUHgwWDQvYWNEd3F6NGJ3bUFj?=
 =?utf-8?B?R0lmSFpDMTh2bzRnTUlzQktJaFJNaW1lSFpaQm9Ed1ZOZTJNVGRNMFlTRy9R?=
 =?utf-8?B?NGI3b0NycDR3UXlBQ1dxdFVmdVJNN1VBaW5aTXVON0lsWVlvVkhoalh0dkUy?=
 =?utf-8?B?Z0xIM2pXT29nK08zU3lEeFZzS0o1Z1JMeFpFY1JYM1hZU0lBOXJUSGRuQkNK?=
 =?utf-8?B?dmM2d0xDbVJ5WU1lUThqZWNLcndEb08zSmIxbjlCa3lVeGlCaStoREFvdDA4?=
 =?utf-8?B?M1NyUG91N254eGUwTldvZXNzd0pVN01pcWptSExFd0dPSE84MWhsL0oyNmRy?=
 =?utf-8?B?RXZWNDdvR1JYemNOa0NCSmZBck5XTFFwcnNXSVFLWmMxT0tMbE82SWp3cG5m?=
 =?utf-8?B?RzMvZkJHZlFSZHd0NnhtTUdwYlhMT01nYU1RU0FjM2hyUFVVMCs2U1NFUlNW?=
 =?utf-8?B?WUhzSVJjenQrNDNySy91bUdQcTE4aTA4YXI4dEZ6N1o4UGpHQTZTUVo1V0sw?=
 =?utf-8?B?QlZBV0ZFeXlDNzd6eXFYNXp0UDRSVVVmS2dRWWJTdXhKczdWUDc1cXdhQVQy?=
 =?utf-8?B?djNNMnQxY0s4L2F3Q3pQTjdxVUd5UFpoTG8vSDdXcGwwT05hMkpnYnUxeFcr?=
 =?utf-8?B?TU9RREVXbnRhTkQxeDhrbmR0M25ENEhIZVhicU1TY0lzajZJTk1wL01VbVZw?=
 =?utf-8?B?d2lacVhTWU1acHAraTJCL1hvd29RR1RvK05KOEZnZVNwTzl0QjY5MWozdjZ4?=
 =?utf-8?B?MnYrekhNRFJTL1AxRnROUUF4S1pGOVREQXNSM0JlWk9hTVZyVUtNY1JHRDFM?=
 =?utf-8?B?SnRxVWZSay82MVZYczM4NW43dGxkMVdoNzVya25HaGlpc2ZRM0VraUQvYU1a?=
 =?utf-8?Q?iCyPjek5j5g9buPI=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e612167-4cc3-4103-e69b-08df540b5c22
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 02:39:48.0313 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MdV5hMO0p4av2jEXBwSsblCZd9M8azpJGuqXyvZ7OvQYh/z/YRG/ceXkXo/i8rVi5LLQI47Ck1DXsBTljvFlKA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB9014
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/6/26 5:53 PM, Eliot Courtney wrote:
> On Fri Dec 4, 2026 at 1:16 PM JST, Alexandre Courbot wrote:
>> From: John Hubbard <jhubbard@nvidia.com>
...
>> -The RPC sequence number takes no part in the match.
>> +A command's reply must carry the RPC sequence number that nova-core wrote into
>> +the command, as well as its function code to be considered a reply to that
>> +command. An unsolicited event answers no command, so a caller awaiting one
>> +matches on the function code alone.
> 
> "An unsolicited event answers no command"

This is a typically horrible Claude-style phrase, that's for sure.
Sorry again for that.

> 
> Could we tighten up the docs here + other locations a bit?

How about replacing that paragraph with this:

   RPC replies match on function code and sequence number, whereas unsolicited
   events match on function code alone.

> 
>>   
>>   The read pointer advances past every valid element, whether it matched or was
>>   an event. An element that fails framing or message-header validation, or
>> diff --git a/drivers/gpu/nova-core/gsp/cmdq/rpc.rs b/drivers/gpu/nova-core/gsp/cmdq/rpc.rs
>> index ffe8b950c1d9..fb7397012804 100644
>> --- a/drivers/gpu/nova-core/gsp/cmdq/rpc.rs
>> +++ b/drivers/gpu/nova-core/gsp/cmdq/rpc.rs
>> @@ -127,7 +127,7 @@ fn write(&self, dev: &device::Device, seq: u32, dst: &mut GspCommand<'_>) -> Res
>>           let (rpc_header, contents) =
>>               RpcMessageHeader::from_bytes_mut_prefix(dst.contents.0).ok_or(EIO)?;
>>           let (cmd, payload_1) = M::Command::from_bytes_mut_prefix(contents).ok_or(EIO)?;
>> -        let rpc_header_init = RpcMessageHeader::init(size_in_bytes, M::FUNCTION);
>> +        let rpc_header_init = RpcMessageHeader::init(seq, size_in_bytes, M::FUNCTION);
>>           // SAFETY: `rpc_header` is a valid reference, and is not touched if the initializer fails.
>>           unsafe {
>>               pin_init::raw_try_init(core::ptr::from_mut(rpc_header), rpc_header_init)?;
>> @@ -278,9 +278,9 @@ pub(crate) fn send_rpc_command<M>(&self, command: M) -> Result<M::Reply>
>>           Error: From<<M::Reply as MessageFromGsp>::InitError>,
>>       {
>>           self.with_inner_locked(|inner| {
>> -            inner.send_rpc_command(command)?;
>> +            let seq = inner.send_rpc_command(command)?;
>>   
>> -            inner.await_rpc_msg()
>> +            inner.await_rpc_msg(Some(seq))
>>           })
>>       }
>>   
>> @@ -298,12 +298,14 @@ pub(crate) fn send_rpc_command_no_wait<M>(&self, command: M) -> Result
>>           M: CommandToGsp<Reply = NoReply>,
>>           Error: From<M::InitError>,
>>       {
>> -        self.with_inner_locked(|inner| inner.send_rpc_command(command))
>> +        self.with_inner_locked(|inner| inner.send_rpc_command(command).map(|_| ()))
>>       }
>>   
>>       /// Waits for an unsolicited GSP event of type `M`. Events that arrive before it are logged and
>>       /// consumed.
>>       ///
>> +    /// Events answer no command and are matched on function code alone.
> 
> Same here w.r.t. tightening up the docs.

How about this for `Cmdq::await_rpc_msg`:

   /// Events match on function code alone.

And for the other two doc comments in rpc.rs:

CmdqInner::send_rpc_command:

   /// Sends `command` to the GSP and returns the sequence number of its first element.
   ///
   /// The command may be split into multiple messages if it is large. Each message carries its
   /// own sequence number, and GSP-RM copies the first message's sequence number into its reply.

CmdqInner::await_rpc_msg:

   /// If `expected_seq` is `Some`, the message must carry that sequence number.

> 
> With tightened up docs:
> 
> Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>

thanks,
-- 
John Hubbard


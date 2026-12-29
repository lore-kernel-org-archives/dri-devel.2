Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F179B606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 01:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uoyw1lvX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3BD3710EB94;
	Tue, 29 Dec 2026 01:24:57 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012050.outbound.protection.outlook.com
 [40.93.195.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BB81310EB94
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 01:24:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KWtAakLhiXEbOWoQsJiLE8Tko4u6j1e3rZ24B7k0q97w9xhFnad73zou5H+9C+gahwq5oGXZbLR7PjoXV1WPaIjQlu4TOBp3M/+5qMhHmTx1wQo92nvAIAaqR1jrLYG3LnvWxvBM7jnf9dXZgh7wXVUnNGos1iCcv7R+4FSAS12Wf1lnca4shkFI3LlT+BSnr/uCTe2KX+HP/srNn8DzpesZH4mIACnc1Zf69N8+YR6i/rIugThxFqKwTR48iaCIUg/GD5tUeBiBRWqgD6o6epDX4uILY0+bPdf0OMGkviMXRJYG9kjn8p6/a7RBiExKfabEoTQdUouHkZhLrN1mFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/a/OUUcsg8Te5uIFz2UpLmKFFlmAL5aOkT+1DCwLl5E=;
 b=WY5IDcG+OvbMwHi068/DjG4y8MG0Et+r6i4AkQgGC+LnQXmDVSjYp/NF328dDfkkX5Rugl29oxT//fuFTg65XnR5/cp89UaZmxdES45Qiudraki/pUBqBZSXFniXt1UXR3T7sFGoJXlu43q2/7KO4Nbr7mR4dPAtTtl/kRZf4Un7q8EhQy/1SCx7+AtAMwZDJ+454PfRxxHRRtpARg7yMt/vsNAWHzfdlXnQ7WLKr/rBPCP7n77WzfWOGclqH8/IZQV7VDWYEjN+2SRIdMy2OOYhqvGvkUA/z8fT10b9zVQAry7PWBLYh+FWpEjvPFBIkjSvgWQrrQco5hqYpQ4+MQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/a/OUUcsg8Te5uIFz2UpLmKFFlmAL5aOkT+1DCwLl5E=;
 b=uoyw1lvXI6l9EmQL8qhQpkuaq6YOgkzx+V4tj2TzqJ8zPOOiws9JB063X9CWQ5jhq8rcNwl6GmYSiZKI2j+V9wJzAwd6yV4KTdWdCDclourn53l+ciKOnY8sdNkH1xl6rGlKxrMd3c3aUL9jHun/HJxhF8eIDD1lcJu4CtyKzaag2kubSoXKleXMJsQIDHniaj5nRxaQGw50ZyJZ9fCvDXpPDGFXVE+PmnivIOsmQeUnPAIq37kegKg65lTYx7d0GhZ6VQL7OlCxE2OKl4ukJmapzcpnmLvfnIDAhnrqBudeqVA38WE3Oj8AcWYtHSxUEFar48RhLrqwnmnLnb8nXQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by SJ5PPFA5F0E981D.namprd12.prod.outlook.com
 (2603:10b6:a0f:fc02::99d) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 01:24:45 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0731.011; Tue, 29 Dec 2026
 01:24:45 +0000
Message-ID: <a141508c-b88e-45e3-b6cd-a7029d6e3411@nvidia.com>
Date: Mon, 28 Dec 2026 17:24:43 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/5] gpu: nova-core: gsp: boost clocks when booting GSP-RM
 on FSP architectures
To: sashiko-reviews@lists.linux.dev, Alexandre Courbot <acourbot@nvidia.com>, 
 Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>,
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>,
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org
References: <20261228-gb-clk-boost-v1-0-d420211c3024@nvidia.com>
 <20261228-gb-clk-boost-v1-5-d420211c3024@nvidia.com>
 <sashiko-outbox-290537@kernel.org>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <sashiko-outbox-290537@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0P220CA0007.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:41b::15) To SA1PR12MB5614.namprd12.prod.outlook.com
 (2603:10b6:806:228::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|SJ5PPFA5F0E981D:EE_
X-MS-Office365-Filtering-Correlation-Id: efe04254-688b-4150-2745-08df654a854b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|23010399003|366016|1800799024|11062099010|22082099003|18002099003|10067099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|7136999003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: yL0rc/l/6KTOExtk0JBtM6B3rdT33SxpFuQy703njmc17hhb39ak29/pFkGL6+XzFp8zgqF1g/mvr+Ji8eby+mDw/VPTQwCmU21y2sQ4NA7eu0iVihrViSx2OdML8ghqP1EyR0ebGTm8llliPIx7TN1QBNkXzw5E/eZIywnD9dDVeJSa/Q5nTgGLsqU6MByb9uZskWhKVvDvycYeHlXEYhjJPcL99sWoi+e2kiZLQjN8TPTWqw8/N2tS+Er4tCzpIZmISOfyWyQTMBFfvAVC6+zbzhq+8hKe2eXVT7BOPJ9TxQfz0/9Kfqj3J3rBOS4uRNHZoDrSxQuE/dUJl+yNN1SDVfM//zmM6k+aNZncOW8p/xKSW+AAEWSE09bQawscwwzjYoP+O37nB+eWL6r1NXP0g4RGKc5A/GL/KiqCrCrGYeqQr/IqAtPk1/qLHVwvI0pDFYZmTWL+cTpY5ENN3xg3eVMPBnpAZvqvLUh6ipatNNnFLmm8nciGGYv/1oJ8N1/7JhYgyeDSuB+cGxDDkjo6E+3JW3zr7dk1HT5IoBjLvTUdG6/4inyJBSmLOuTqsdAJG/hfE4ou1uZj2g1vlbIldH1Luzl05rdDIVaKrfDQ+KysermEXUZwoGlC8s9/bRr1jIp+EZ/jUlRZJ31Ve21ahxIn1olodlqzsMbI/Mg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR12MB5614.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(23010399003)(366016)(1800799024)(11062099010)(22082099003)(18002099003)(10067099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(7136999003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SDNDS1QreGVVTHdjL0pwbVc3K0FKL2g0VlBlTG5DOWEvOHAwYkpWL0RBV3Rn?=
 =?utf-8?B?bXY2dkpIcnZMaDBOMHVaeUhWTk1KcTVHL1BYeFFKSG1wd2ZqemtkSHc2Q2hZ?=
 =?utf-8?B?TzhKZ0JHUDRvWnNPL3J6S2wrZUthdEo4ME5OZzJZMjNleW15TzN4aTJHZkZp?=
 =?utf-8?B?a0RDRllOSmJMTXBWN2JmeFVnK25JeEFoUHNQNkZJdzY1RW5heFc2eWU4dXZw?=
 =?utf-8?B?dXVSaEtrUUlqV08vRVRCaUoyMVFnTTZGRysxVjY3TVE3OXFYM3IveE9pdDdr?=
 =?utf-8?B?aVhUS1FJcDRwa2VMcDNvOTlFVExvSGtIUE5lYnRWZkJ6YkRrNFk3WktFTjcx?=
 =?utf-8?B?R3U0Z0lFeUJrb2ZWdTFoTGNueXMreTVIRnNjZzVDZC8xRks5bkErdTRWOXlK?=
 =?utf-8?B?K0E1YlZCYWE0MUhlcllZWVV5WDZhTlZnOEtNYWFrU2N2eUZnQldoM2M5ZHpV?=
 =?utf-8?B?WEtPOXFQM0t1K3gwUlNENkFwN2VHclhMVy83c2lTRWo5WTJiMTg2L3p3WWdS?=
 =?utf-8?B?c3lhM3J2Y1E2cy84OEw3dUVLNXdxcStzaDJvVVVtUHdjTjJQaTZzeHVESDBZ?=
 =?utf-8?B?WUg3S3lQSDQrN1V1ak9VejBncnk0UWlnZDByL3RJN3F3SXRiZWd4ZldFRTFS?=
 =?utf-8?B?MWN0cm4raml4a3FmVE00OUZOeDhVQjB6UEgzMGFRVnBOa3RWM2RWTlp5ekpG?=
 =?utf-8?B?T1pVaFI2RkNrUk90dXZvU0E1emZUV1BaK1hDU0NYbHlZRXlDV2w2ZmdqelJw?=
 =?utf-8?B?SUUyL2lNM1Jxd0RDbTlaZ0JpaWkxRHliaDhpVk9KcTA5c1JHTitzM25kLzU4?=
 =?utf-8?B?NzhGZ0ZaUUdtR1Y5N0NPZFhkSkpOYklValNvdk1sZ0t3TEpXc0ZyMWcvV0R5?=
 =?utf-8?B?YW5WUXBCQzhsUnIya0FTWDllVVFHZU5USDcydlhTcU5HelE3cXZ6bjdBQzRS?=
 =?utf-8?B?SHVLVXdDRGZqd09EYTVwUlh3OWhSWFF5TS82NnIxRERIbjlQeXE5dlBVVW1U?=
 =?utf-8?B?bnduVkliSmt1bEY2bkllUExxRktySk9RMjU1L1RseE91U2tQcHROd3ZXdzdi?=
 =?utf-8?B?cE45MU10dXZORzF4UUpWZ1JuRklLdWcrdC9MTm0xYjFhbXV0UUFNMjhVd2NU?=
 =?utf-8?B?YTM1Q3ZvMEpoMjRDc0lhOEZhL1lONmt4ZkFWOWdLeFBXUG9oYUtXZmxsZlFT?=
 =?utf-8?B?WDM4MUhWeEEyRmNPNmFjaC9mMEd2SHd0NTZUSXAyRHlJRUgxc1pvQ0NjYnpu?=
 =?utf-8?B?Z3JNdnRDZUgzQ3Y3U3cyaHlpZWRiQWZJZlBWczJYa0EzWGJYY0RWbHpLdkpC?=
 =?utf-8?B?cHFZbE1GZHNuZm5WeG1XQ1ZyUlM5YWZOSmxCVE00ZjgwMkVSeDcxZnB6OU5X?=
 =?utf-8?B?Ny8xczlVNTdST0hFbkh3UkhORlo2M2VtMDlTM1Y4emZhZk53Qm5UdjFSRFdr?=
 =?utf-8?B?QktjQUhkZUsvR05YYnA5K3dzaldJNE1XTFNkMk9MU0RSY1Noc2M3YjdKSExx?=
 =?utf-8?B?YlJGZ2s0bkMzakxzSnZKRUFOZWgxbU1MYy82Z003NzBGcXBiZHlVSy84aElF?=
 =?utf-8?B?UmQrMHM5cXZvR3FOdkZMbTlWektxR3doTFl4eWF4RmUrWkRkTjB1UThJUHdB?=
 =?utf-8?B?S3llY1RCb2VjRUVhUVppd2grSkw2SFBEWlRrY3I4WTJleFJOKzBYbHBLYTN4?=
 =?utf-8?B?TXExUTRmSWpKTUxJeUpQVEp6K3RSTGFlSXlQODhVNmtOWUx4VDIyRmJjTnh0?=
 =?utf-8?B?NU9DYXFsb2Q4MGxMb3VyeGM3RXdKZDRIUkViMjVndWM5MXkrVE5Oc25qcGpX?=
 =?utf-8?B?aXRGVEMxaVZHcmk2bHh0VE5HVnRhNVh3ejQranFhdHdSRGsxelo2REpZM1pv?=
 =?utf-8?B?QVk4K3kzVEgxN3JsVy93KzkxVUJvd1dFSjN3VGg3SUpzaFhVdFEyRGFjM0N5?=
 =?utf-8?B?MWsrTDdLUXZPcEVIS0tEajErSzdqeGhLMUl0azlSbVIwVXZrYlFxWHhBK3Zr?=
 =?utf-8?B?N0IvaFV5bjdyOEljT3RpYi9YOHVJT25BeHlKYWN0M1ZsQUxnYlR4MDgzcVFV?=
 =?utf-8?B?RWV1RWxpS1NUMTUwN2FHejFacW5aQktrZzFTaWlDYWFMelI4Q1Z3WUhMYy9I?=
 =?utf-8?B?N2JqNzJPUEtha1hQL2dBVE92OW1SUmh2ZTdTMzZIQ285M012KzA4ZUlIL3pK?=
 =?utf-8?B?bUwwWHRiMkVGVXNMcmRSL1MrbGRsMVVnUGptVnhsakxzQ1ZZeGN1S2huNnNI?=
 =?utf-8?B?VzdsUGZSUXp5bUhFb21URFl5NHNzZ3c5ZVJBMFY0c3ZDUGpLWnVtRTlBTExN?=
 =?utf-8?B?R0dEZWdKd1I4clpXdmY5dFIxNkpTNFpVYy9kbG1KeTF3bkxCOHRzdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: efe04254-688b-4150-2745-08df654a854b
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 01:24:44.9746 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QW+0+qrm/f2bv5qVDYJAP4uUZ3hI0yYhCIhM8ursU0c9jJPmrpjeIFAXS/nGbU0KX2WMbmcEJBqR9uk8osa1xg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPFA5F0E981D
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
X-Spam-Status: No, score=-13.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/28/26 6:34 AM, sashiko-bot@kernel.org wrote:
...
>> @@ -172,6 +184,7 @@ fn boot<'gpu>(
>>  
>>          let fsp = unload_guard.1.fsp.as_mut().ok_or(ENODEV)?;
>>  
>> +        fsp.send_clock_boost(dev, ClockBoostState::Enabled)?;
>>          fsp.boot_fmc(dev, &fb_sizes, &args)?;
> 
> [Severity: Medium]
> Should unload_guard be armed after send_clock_boost(Enabled) succeeds?

OK, this is actually pretty funny.

Let me first say that I deeply appreciate the hard work on the part
of Sashiko's maintainers. Sashiko has *dramatically* improved on
Rust for Linux over the last year, and I can see that it will soon
be indispensable here.

However, in this case, I do think that we can leave things just as
they are. There is no need to optimize for speed of execution in
the failure case. :)

> 
> Because unload_guard is already active here, an error from
> send_clock_boost() drops the guard and runs FspUnloadBundle::run() even
> though clock boost was never enabled and boot_fmc() was never called.
> 
> FspUnloadBundle::run() then polls for GSP halt and sends an unpaired
> ClockBoostState::Disabled command, since send_clock_boost() only checks
> clock_boost_supported().  After a timeout in Falcon::recv_msg(), that
> overwrites FSP EMEM at offset 0 and adds another 2-second stall.
> 
> Extracting ctx.fsp and enabling clock boost before constructing
> unload_guard would avoid running the unload path on this failure while
> keeping the same drop order relative to args.
> 

Maybe so, but it doesn't seem worth it to me.


thanks,
-- 
John Hubbard


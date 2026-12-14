Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6289D606A32C
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:11:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jNqaHqBA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C7C9D10F72A;
	Mon, 14 Dec 2026 15:10:57 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012027.outbound.protection.outlook.com
 [40.107.200.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0E4D410F726
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:10:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i+aKrHjeOxhbOfLu6ght1693nZNUWiDA81SaBFx8kR9wAMJZzvpBCUBM8DO0ka7XV+2WHneOZj24ee8tGjJFe50+Dqd/+R9apKHhE4DqfnkyICbQ2L00UyuAk6A8rP4EU+85qguUzS2mzRwYs+dFj6kq1t+e0DxcLRyFDf1CS4ThuY2xzPTcSk1eOFTkxaPoEwvruWKIBIuX+5au0+hFjoOVZXCMhD+TBGPHPYWvlIVzI0vGIh0JkONBO7QomxdJdeJTUA9qlAk6VLbU331HCBFWOqCK7DDFEpnnXVt1hkf9/FmJ/nXngeHfgOha5/0kCxjVUODRCBdZO+V9fd58Xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k8PYzdRlGQ56MbIj0+dFuAA19JOxZl+f/0bmLiyVo/o=;
 b=E+87RBG/MsdPDzgP7SEZYgPlALRKXDbpbt2GGXWPEBf68VxYQ6RVTY9k8w/H3KXripjNqfQ0s3HsorXuFbHwwFXSFz2f3yshCj+muwcC2dM1LTcVdJY4f6D3HIByeEdLHdX9dpJSede5znft2HmESPF0nZeVNvZoJXh6LR0dRxY2941p1PsCzWxHD2LDEWD1sc6RM4brMX14HptzpMsUQKNE4OdilNyn+q7Vdl8p+pPaNwj7j2seWgfGmQ/lrC1NAgMTQKNWK77BLQ7LLp4zeI5Gf90gNw0KL0CJ0hMgbPEwslVwF7qHkQkie9DdK0OirZbMCRlF385jnzHdm33//Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k8PYzdRlGQ56MbIj0+dFuAA19JOxZl+f/0bmLiyVo/o=;
 b=jNqaHqBA2yoPJRfX1x8iFIsOMo7hT533FNs9Vuvtygk/GO/wnlD5ZADCrbS/f2Mz4oWi8Pgnma93DwPKtm7muAY6jjQirNUslkOl+rLgFDm0XBsEdmU3FOEDLiMBuTo4sms/4tQ9bSOaP9hSpaNxCL+Jc9VwgX7I1An057spJBSQwKU/aorUpeGMSdxkXp+EDYkc9eBon/3NO91JPoBW80qiAnbgOZi6oNsYOXjskfa7DD2hx1wlt5Yy3bgctAtvRJJGNz/mjPkNcSkyI6j/uCj+uFYzXq8m5j4+V5SKjpWTpisjaVp+af24/H1tmGvSpFSCRZYurz7Wqarb89cg3g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CY5PR12MB6549.namprd12.prod.outlook.com (2603:10b6:930:43::6)
 by SA1PR12MB8644.namprd12.prod.outlook.com (2603:10b6:806:384::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Mon, 14 Dec
 2026 15:10:47 +0000
Received: from CY5PR12MB6549.namprd12.prod.outlook.com
 ([fe80::2cdd:a549:db13:202b]) by CY5PR12MB6549.namprd12.prod.outlook.com
 ([fe80::2cdd:a549:db13:202b%5]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 15:10:46 +0000
Message-ID: <ce905798-39f6-46c3-b984-d1b13237828f@nvidia.com>
Date: Mon, 14 Dec 2026 10:10:37 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/2] vfio/nova-vgpu: add the Rust VFIO variant driver
To: Alex Williamson <alex@shazbot.org>
Cc: dakr@kernel.org, acourbot@nvidia.com, kvm@vger.kernel.org,
 rust-for-linux@vger.kernel.org, nova-gpu@lists.linux.dev,
 linux-pci@vger.kernel.org, jgg@nvidia.com, yishaih@nvidia.com,
 skolothumtho@nvidia.com, kevin.tian@intel.com, airlied@gmail.com,
 simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com,
 boqun.feng@gmail.com, gary@garyguo.net, bjorn3_gh@protonmail.com,
 lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com,
 tmgross@umich.edu, jhubbard@nvidia.com, ecourtney@nvidia.com,
 cjia@nvidia.com, smitra@nvidia.com, kjaju@nvidia.com, alkumar@nvidia.com,
 ankita@nvidia.com, aniketa@nvidia.com, kwankhede@nvidia.com,
 targupta@nvidia.com, linux-kernel@vger.kernel.org, zhiwang@kernel.org,
 zhiw@nvidia.com, boqun@kernel.org, daniel.almeida@collabora.com,
 tamird@kernel.org, work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com,
 kwilczynski@kernel.org, dri-devel@lists.freedesktop.org, peter@colberg.org,
 "Liam R. Howlett" <liam@infradead.org>, linux-mm@kvack.org,
 Lorenzo Stoakes <ljs@kernel.org>, Manish Honap <mhonap@nvidia.com>
References: <20261204144900.286240-1-xinmengs@nvidia.com>
 <20261204144900.286240-3-xinmengs@nvidia.com>
 <20261204161200.59447621@shazbot.org>
Content-Language: en-US
From: Simon Song <xinmengs@nvidia.com>
In-Reply-To: <20261204161200.59447621@shazbot.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0002.namprd03.prod.outlook.com
 (2603:10b6:a03:33a::7) To CY5PR12MB6549.namprd12.prod.outlook.com
 (2603:10b6:930:43::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PR12MB6549:EE_|SA1PR12MB8644:EE_
X-MS-Office365-Filtering-Correlation-Id: 3378f176-76f8-4f33-e63d-08df59f46dc5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|10067099003|261026121527099003|261026140227099003|261028144727099003|261022113327099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|56012099006|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: LXOzyBZ7liUC75n0jjXjFf9fvYHq4AEBqBsFYtAZrCd19amQ3RShhU8nEzTANeevfIL23DRe/lIPTldXGIpRgNFkG9vJnlQO9AY3iHhdeY9PLHqyDnjYdPjph1YRlpUIV2Y/fTZt6R5W2hfVvbjOXBGNZTTvrfuLQLtnsnfyrG8HCjgQPsPiCmf/Tt626An3HlorSbKZmYAX8Blr6xPClKO+cQ9i07bSs9XUSgYImBQyjLADb2jbG/i3yMPMpbvnviQlRtI7IA4krb6kGqce5NIo5ELOTwAR6wxY1XTxVFsfk1GkBcJ7lE16sxDUSgBighrw38ITKtYMEjUopVfeGaYYAgFrSHx3nnHHPHWQC/F4sZcDeQnFCQJhtILLe+Js7F0zJVfDOTf/Puyw6vuCSdhRfFD318/ykHSNEkehgp+bnrpRzdWZtd+t3xPzPvQEkTAOpKDtEh/UAjMa7D1JrO/NH45lbMSmHiZ+YK94HungNUFMrn5JDbqsGNpQW+zwDNiaccSSzxxkZVQD+c+bEei4Mhu4RoF+f/8CT4MMxTTnFNIjbBrkmwoKrtnvNbkpWwtgGKEFg2ISPg4kihyzEz/3sncp5d4DnpHj95sGVzT8JvN5vlnCXI8UtZqViw6Gn0Y1Uj9Tb4NDXVrXJEFq0PkULc42eeOs8KoSAJeQLCs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY5PR12MB6549.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cVA0UXB3Z3Z2d2pTVXdldHhHQ3BIZ2k2TnppdnNtdmFPczhnVWl6Z1FiSkI3?=
 =?utf-8?B?MHBaNTJPejNPc2JrUkxzNG95TnlUcHR1Vm5qRWFraGpDTkw4ckpsT1EzcE02?=
 =?utf-8?B?UTBxRnp1MjFSQTRpSmo2QUkraUF6V0tubkZRZjRSV25STFM1c2U5ZlVsS0x2?=
 =?utf-8?B?cVZaU1dyUHk1WE1TNFBTMlQzQnloOG1sZVI4QS81Zk1OdlJZZlJwY2hpdk55?=
 =?utf-8?B?M3RFWWRGaUw4OUhhdTJGVE1yd2tSd3c1MkttWHFiVHFyM01iM1VrUG1NTUlu?=
 =?utf-8?B?Zmg2b0VzZ2svUm8wZ0t5VEFyV2tZWVZsMVB4UW9VQTV4OHhxQnltdGdMNHhH?=
 =?utf-8?B?T3Z0MHl4NXhXTVZ2OE84MkRDMUxNYW5GODdwNUEzRitZeXlUV1RCSzVMNXRo?=
 =?utf-8?B?WDl1VUM2aGY0ZElvMXFmMVhIb2VVT05VZ254VVJEWU5RbVg5QWJTNnpocmRF?=
 =?utf-8?B?bzZyY1N1SWJqdXdYeGQyWm1yZ1psRlMveGkyWVJvUkhmU3J3NkRxYVV4N0Jy?=
 =?utf-8?B?di9CQmkvYm1PeXZKemRWS29SRGdqWnpHV0pxTFdYOWJ4QnU3Tm51UURaWHA4?=
 =?utf-8?B?WDQ4bTdlVGxrNXF2TlNnYVVPNzJSMmxmQ0c2dzYwRUtBeHhvbFYvckVEM0Z2?=
 =?utf-8?B?WVVWMzlQZWxwUFNZYk9lUzFNcjdYZ1JqalRaaUxCUy9UR1RmYmRXWnJlZDlF?=
 =?utf-8?B?ejN3Ky8rZmtxTDIzbUNRaE9JY2pTbmxaalAxL3h0MHVmVDlmcXNzOXJRbEFt?=
 =?utf-8?B?ZFpPK1RIRWpNYTVWbU9xN2N3bmExU3Rtc2RPODc1U2V6UTFEa2hVVU5UU2J4?=
 =?utf-8?B?R3NydlZGSmI0b016REw2VWNjSm9MZjY3Zk95YlJyS3hicDQ3RnpHVUpTdEJi?=
 =?utf-8?B?Yyt4VWxKT0pobmxrdkJOU0pGZndRVGxxTWlhNlVzSXQxRkkzdkhDelMrWU1y?=
 =?utf-8?B?L1ZCOWcxQktqdEs5T1VBZFpnamRnZ0pmd2hZSmJSMk4zRW5xWTB5NkkvV1Aw?=
 =?utf-8?B?L1ZCR1k5V2Mza1hvRzFLbHo2eUtFd1RNWDVSSE0zUFE1SFRUS1NEYjRzL095?=
 =?utf-8?B?VThnL2lPbUJST2ppcDhIcVY3ZUhEcjlrRUtYbmhSYlpWdHhObnAyd3Z5TFdY?=
 =?utf-8?B?Tnp6cU5keEUwNExFdWE2TDhtb3ZpOEk0Yk9WMGVtenFmbjN2NnFqSXZjTDdt?=
 =?utf-8?B?ZUpKTG1PWFI1TkJ6Nm5yajRmQTIrVzFodmd4VW5sOENxNWQrNFJTVGx2Rjhl?=
 =?utf-8?B?YlFJMEZoNkZXT1ZtbzJxbG9XajZIWnBoZjJXQ0RVQkFCVFovcUpvM0xCdENJ?=
 =?utf-8?B?anBvelAweTJ4NmI2bEhyY1YxRlN0bDZxZDhWeGJJSVEyWVRsL0JTaDdIMXpO?=
 =?utf-8?B?dlp6Y2lmcGYxd0FySnU3NHYwOStNVmJMaEZGRDNudlRWUUFvak5aWkY5aGZ1?=
 =?utf-8?B?UUZ0TEo0WkN4SnRMOWw0Q3hyL2JkbkZUc25QOGh6TksxNlEzUTYxT1VockNH?=
 =?utf-8?B?SjBxMVpSNWxPSlR6TWNweVJUYjdNZzdxQWJ4YjA1OWEreGxkTm9qSUltNDNu?=
 =?utf-8?B?UjlodHNHRXlqSlJlSS9mbFYzeU9NK0dyUDhqYi9ENGdxMXZrdEZWTTRTcDU0?=
 =?utf-8?B?Vjc3WFVQajVkTW5UTU5wWUNCQ0NieFArcmFwNDJuc2NKQTBMaEpzRmg1TUtC?=
 =?utf-8?B?ajlLem5BRDNvWGdkampqcy9CQVJPdm5wdXZ6SG5xbUFyVHlYUVRhZ0dmUU5G?=
 =?utf-8?B?QTJ4SmhDT3p5ZzBhY295S2xKV29XUmVQUUE2a2NiWmVjdUVsUzJUdDZlZUh0?=
 =?utf-8?B?N2xoTjJkQ01QR0E3YS8zNmxoOExONWUwTi82MUc1Q0p5TFRBYWhobTZpa3hB?=
 =?utf-8?B?TC8va1pDQTE0QWc5RzgzazNWOWNLQ3RwWHBQSlB6bFo2aXhDWithRzlZQXN0?=
 =?utf-8?B?eWZVVHBZUi9yNWFxWjFyRUc0SjRFdnVvbDAydVpmNVF1NThzZHpaUWJrNTBr?=
 =?utf-8?B?T3FzM0RmL0FnQUxWSzdWbnhDMTZ3cVk0TGd4dUdsZmgvYjhyYmJNeFR5OVpq?=
 =?utf-8?B?eDFKSGd1T3NkNDgyTzBMdUNhakpLSDIyZVpQNmtNOUY2bmxlcHl1U3B1dEVx?=
 =?utf-8?B?NEhEbGsrcG9hZHhRbyt2ejIxZ3lrM0tBdXdYVXpKWno1N2JYV3k2cmNZcm81?=
 =?utf-8?B?T0w3ZkFMQ0V6amhzUWhYTjNvQWxYZFplWUR4U3lqS1lHSE1HTkhIZGhIMW9v?=
 =?utf-8?B?aU5mRk9RT2pLMzMxeGdvWXI0akJpQVFRNkZjUUtSOWZ0SWZHcWdUK2h5aDZa?=
 =?utf-8?B?NUlKTUJCUmNDMHM4NjZpcXB4SVlyVm9CUjc1YzJkUmlGQnhVN054dz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3378f176-76f8-4f33-e63d-08df59f46dc5
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6549.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:10:46.3311 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ndh867l0UXeiDfA/UAEFRs6XSQgBys8V+7tPSoNfCTRADvXwLBFnpVaiiPHy6uV71RT9hGD1IdUGN9Xdvwlpyw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8644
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/2026 6:12 PM, Alex Williamson wrote:
[...]
>> +	help
>> +	  This option enables VFIO (Virtual Function I/O) support for
>> +	  NVIDIA virtual GPUs (vGPU). It allows the assignment of a virtual
>> +	  GPU instance to userspace applications via VFIO, typically used
>> +	  with hypervisors such as KVM and device emulators like QEMU.
>> +
>> +	  Devices without an available Nova vGPU interface use ordinary PCI
>> +	  passthrough. Both paths use the VFIO PCI core defaults; vfio-pci
>> +	  module options do not apply.
>> +
>> +	  The NVIDIA vGPU allows a physical GPU to be partitioned into
>> +	  multiple virtual GPUs, each of which can be passed to a virtual
>> +	  machine as a PCI device using the standard VFIO infrastructure.
>> +
>> +	  If you don't know what to do here, say N.
> ...
>> diff --git a/drivers/vfio/pci/nova-vgpu/nova_vgpu.rs b/drivers/vfio/pci/nova-vgpu/nova_vgpu.rs
>> new file mode 100644
>> index 0000000000000..21d3ad70c84ef
>> --- /dev/null
>> +++ b/drivers/vfio/pci/nova-vgpu/nova_vgpu.rs
> 
> We've been harassed previously for naming redundancy, which is why
> newer variant drivers are using main.c for the variant driver code
> rather than duplicating the directory name.  Can we do similar here?
> 
We can change it, but I've seen these patterns across various other rust drivers (nova_core.rs, tyr.rs), 
rustc takes crate name from the root file name, so to keep the crate name different than the file name,
i would need to specify #![crate_name = "nova_vgpu"] to override it

>> @@ -0,0 +1,522 @@
>> +// SPDX-License-Identifier: GPL-2.0
>> +// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
>> +
>> +//! NVIDIA vGPU VFIO variant driver.
>> +//!
>> +//! Nova VFs own an instance between the first VFIO open and last close. Other
>> +//! matching devices use ordinary PCI passthrough.
>> +
>> +use core::ops::Range;
>> +use kernel::{
>> +    bindings,
>> +    device::{
>> +        Bound,
>> +        Core, //
>> +    },
>> +    io::resource::Flags,
>> +    pci,
>> +    prelude::*,
>> +    sync::{
>> +        CondVar,
>> +        Mutex,
>> +        MutexGuard, //
>> +    },
>> +    uaccess::{
>> +        UserSlice,
>> +        UserSliceReader,
>> +        UserSliceWriter, //
>> +    },
>> +    vfio::{
>> +        self,
>> +        pci::{
>> +            GetRegionInfo,
>> +            Ioctl,
>> +            Mapping,
>> +            Mmap,
>> +            Open,
>> +            Position,
>> +            Read,
>> +            RegionInfo,
>> +            Write, //
>> +        }, //
>> +    }, //
>> +};
>> +use nova_core::{
>> +    NovaCoreVfApi,
>> +    NovaCoreVfApiHandle,
>> +    VgpuInstance, //
>> +};
>> +
>> +struct NovaVgpuOps;
>> +
>> +struct VgpuRegistration<'a> {
>> +    api: NovaCoreVfApiHandle<'a>,
>> +    gfid: u32,
>> +}
>> +
>> +#[derive(Default)]
>> +struct InstanceState {
>> +    active: bool,
>> +    resetting: bool,
>> +    reset_error: Option<Error>,
>> +    fb_bar_reg: u64,
>> +}
>> +
>> +#[pin_data]
>> +struct NovaVgpuRegData<'a> {
>> +    pdev: &'a pci::Device<Bound>,
>> +    vgpu: Option<VgpuRegistration<'a>>,
>> +    fb_bar: Option<u32>,
>> +    #[pin]
>> +    state: Mutex<InstanceState>,
>> +    #[pin]
>> +    reset_done: CondVar,
>> +}
>> +
>> +impl NovaVgpuRegData<'_> {
>> +    fn lock_instance(&self) -> MutexGuard<'_, InstanceState> {
>> +        let mut state = self.state.lock();
>> +        while state.resetting {
>> +            self.reset_done.wait(&mut state);
>> +        }
>> +        state
>> +    }
>> +}
>> +
>> +struct NovaVgpuOpenData<'a, 'res> {
>> +    registration: &'a NovaVgpuRegData<'res>,
>> +    instance: Option<VgpuInstance<'res>>,
>> +}
>> +
>> +impl<'a, 'res> NovaVgpuOpenData<'a, 'res> {
>> +    fn new(
>> +        dev: &vfio::pci::Device<NovaVgpuOps, Open>,
>> +        rd: &'a NovaVgpuRegData<'res>,
>> +    ) -> Result<Self> {
>> +        let mut state = rd.lock_instance();
>> +        let instance = match &rd.vgpu {
>> +            Some(vgpu) => {
>> +                // The firmware DBDF format has a 16-bit PCI segment field.
>> +                let segment = u16::try_from(rd.pdev.domain_nr()).map_err(|_| EOVERFLOW)?;
>> +                let dbdf = (u32::from(segment) << 16) | u32::from(rd.pdev.dev_id().into_raw());
>> +                let vm_pid = kernel::current!().tgid().try_into()?;
>> +                let instance = vgpu.api.open(vgpu.gfid, dbdf, vm_pid)?;
>> +                let info = instance.type_info();
> 
> A comment here explaining the scheme of instance providing the device
> ID would be useful, it's potentially confusing that the host VF device
> ID and guest VF device ID don't necessarily match... or do they?
> 
Will do, something like this:
" The guest sees the device ID and subsystem ID of the vGPU type, which need not
match those of the host VF. The subsystem ID is replaced in read()."
[...]
>> +    fn reset_prepare(rd: &NovaVgpuRegData<'_>) {
>> +        // PCI holds the device lock, and VFIO may hold its memory lock. Open and
>> +        // close release this mutex before entering the VFIO core.
>> +        let mut state = rd.state.lock();
>> +        state.resetting = true;
>> +        state.reset_error = None;
>> +        // A VF FLR is reported to the GSP firmware, but does not release all
>> +        // guest resources or scrub the framebuffer. That work can exceed the
>> +        // FLR time budget and delay other vGPUs if done in the FLR handler.
>> +        // Request it first through nova-core, which owns the PF's firmware
>> +        // interface, to quiesce the vGPU before its VF is reset.
>> +        //
>> +        // Using PCI's prepare callback also covers host sysfs function
>> +        // resets, in addition to VFIO ioctl and config-space resets.
> 
> Only while the VF is bound to this driver.
> 
will mention that in the comment:
"While the VF is bound to this driver, PCI's prepare callback also covers host sysfs..."

Thanks,
Simon

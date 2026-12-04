Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23955606A33C
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 02:13:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Q2Ay3Gfp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C8F610EBB3;
	Fri,  4 Dec 2026 02:13:23 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010051.outbound.protection.outlook.com [52.101.46.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 58D6D10EBA7
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 02:13:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qtv9LQObpfyDObokEIUuvXWwhzCzdxxgPEamvMD2TyHlqH/6lzgSelb59i4YzLi3PboL+GWE1uAubX595QajvpkM9KRBq0hpuzggPqXUHDyrSgoO8IaS51mb65ljFRYGNAJ8SUvze/pOoT1QwSkrgSzBFwwSRU6BE5TPKEzH1AxD2RUsmfvVVvIPFFpEqc1cA6SCuL1Pvuw6rYOicGc9mGS9CumL+Soexe+pbEWtOnS0xaXiMgehwKxR4bHf/G6vnj8GdpYZjSogcnrk9MF5XnLIsPKz7G1uHfARlMQDkvgmcom5mFCVhAnIZvogCxE1IAO/519IQT3SsJNKfeyzmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c4DzXMovfsr1lDZRnTi83BIgcfyErCQVGuxEBXMgPss=;
 b=Bltusl9QhLo8MaEfc0RQPTykI0klIC/kZwbo7JLbhwFg/GuKll8Y/MDPU7CzR734IZUAsHBAl4bw7m/OcpgV8MupV3CSHCvLU2KFaI8KKH44HTUg9VKk8ihUnGnKgxxTKG201Sej6BOnwemmIMma6sFYN3midrEBfY9xvfr9nRgvduYTTgXDy8juytdB8qap6ese7lxld+FGiyI7nMWR3Gv42biav3h4qlVPxMS08JLXwEEQtuwX4ynv3qXzMyG6yXP4W0nxrWFCsO6b18zMfs7y6squJzjw8bRUMqp66Djs+N0cEl2dYQfFsJKh1HlEX7BhiFhNLXSU8BlHqWyTug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c4DzXMovfsr1lDZRnTi83BIgcfyErCQVGuxEBXMgPss=;
 b=Q2Ay3GfpXlQqF7gXNgw3qgJlXsUWziJzqvaB9SKoeL9FItb0xfSHWlMFmpKYzcgQjL0W8j84dkC2QbC4mApEOOFkwO+gt6tsZDCOoNnvc4yOGgi9qG044xEeBSxy7VnSJ1SxyVVc5V/NfSiZ5uo5oAkvEiDX75fMBFcahhrh7/CsBU4/GbRfiBsX7npvy20zwSaOUkUD59Je4laRK7ww1Z/io4V0DUZeJ/7UTk+pExLCiExb+qEkyU4JhXsRtsYNGWrtd2poH5hTKNeswyUROLbRtLGX1O8q3tF3Oxos33Z4UNIyK/8zbj7Mn0/kFhgyjPafKgd3R/vMLi3bihj84w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CY5PR12MB6549.namprd12.prod.outlook.com (2603:10b6:930:43::6)
 by CYYPR12MB8750.namprd12.prod.outlook.com (2603:10b6:930:be::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 02:13:08 +0000
Received: from CY5PR12MB6549.namprd12.prod.outlook.com
 ([fe80::2cdd:a549:db13:202b]) by CY5PR12MB6549.namprd12.prod.outlook.com
 ([fe80::2cdd:a549:db13:202b%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 02:13:08 +0000
Message-ID: <67968e48-afca-4ee6-a259-437d4a778edf@nvidia.com>
Date: Thu, 3 Dec 2026 21:12:59 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/5] rust: vfio: add PCI variant driver abstractions
To: Danilo Krummrich <dakr@kernel.org>, Gary Guo <gary@garyguo.net>
Cc: acourbot@nvidia.com, kvm@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org, alex@shazbot.org,
 jgg@nvidia.com, yishaih@nvidia.com, skolothumtho@nvidia.com,
 kevin.tian@intel.com, airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org,
 alex.gaynor@gmail.com, boqun.feng@gmail.com, bjorn3_gh@protonmail.com,
 lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com,
 tmgross@umich.edu, jhubbard@nvidia.com, ecourtney@nvidia.com,
 cjia@nvidia.com, smitra@nvidia.com, kjaju@nvidia.com, alkumar@nvidia.com,
 ankita@nvidia.com, aniketa@nvidia.com, kwankhede@nvidia.com,
 targupta@nvidia.com, linux-kernel@vger.kernel.org, zhiwang@kernel.org,
 zhiw@nvidia.com, boqun@kernel.org, daniel.almeida@collabora.com,
 tamird@kernel.org, work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com,
 kwilczynski@kernel.org, dri-devel@lists.freedesktop.org, peter@colberg.org,
 "Liam R. Howlett" <liam@infradead.org>, linux-mm@kvack.org,
 Lorenzo Stoakes <ljs@kernel.org>
References: <20261127224928.1511382-1-xinmengs@nvidia.com>
 <20261127224928.1511382-4-xinmengs@nvidia.com>
 <DNADTLFKJ1RK.3926JZRGLFCG3@garyguo.net>
 <DNAKJDWJ4JHK.JRY1IDO00NSZ@kernel.org>
Content-Language: en-US
From: Simon Song <xinmengs@nvidia.com>
In-Reply-To: <DNAKJDWJ4JHK.JRY1IDO00NSZ@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR05CA0087.namprd05.prod.outlook.com
 (2603:10b6:a03:332::32) To CY5PR12MB6549.namprd12.prod.outlook.com
 (2603:10b6:930:43::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PR12MB6549:EE_|CYYPR12MB8750:EE_
X-MS-Office365-Filtering-Correlation-Id: cf34b227-18a6-4d29-d394-08df51ac233d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|7416014|18002099003|22082099003|10067099003|261026121527099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261022075727099003|261022105027099003|261021121427099003|261009223027099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: 3hISp1+GlIhslNjfDEdxdyr2u34du+THX8DjMBK1p85GhOx7ITu0DJQpBEe6jRp3BwyP9FnMP9hcg2Tcd6rh9erwnI6Ea7CFOzuKuv83ROntElKv5VuEmijzhYOix+ZbA4Rqvt9jV24KRUglDWBh999A1gEdWQT73bXeae/rlZddcPGg+g8m5aTdhpDk1QrwGx29ow49RLqBjsNCt4R5SesbBi9Ck3Chzs0bppYQEl1q7Kml8z6n0owsSO4+XS/62X9hwmhdA6DBf0SXOyfnxKFJxPu1Gb9IXiUJBByDAv/eLO46ArYptHx+C3dWWIMg2zX4FYG4sbcIUVzzt/91keQtpSa/UqA3urnP5WlvEmYfKzzetGXv2iOb3KuKPcOaRh3j5XoO6KqNtzKO/LAOc9ETBoSf5f3OXXJVlfYN51shWEm4DMZDRGRvqh5MZlgdgFwnF8xEDJE6lt60REYak7TKw96Mhb/ws2zoPfKvruIRKbZ5lfwpvoAQrJYvXrjMBiU7XDs4mJGQWKZO5089iZ7lzXew1+UTKbkpmfWsawCZFoCfWhgVNVc2i0Fkvp6AoORKfegr1Sq1jiAPijFVATCd5MJ+ZAyot86ghBDhbYINuzvesFe2/1ImKyVHvsspdkBxX49a9HqaeHoKh/1HO758yemWKfHslw6GgfOPW2E=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY5PR12MB6549.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261026121527099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WXVPVGJHSDVoN3VIWGFsZi9GbmdvamlpUk8zZU1TZnFXTjhZUzdOalBra1ZE?=
 =?utf-8?B?ek44U3hNQ0lMRDVLRGx0d3dkYmVDTTI2NmtrQUN4Z0tqTXgyUEpObHcrakZN?=
 =?utf-8?B?dEVMT0owR0k2anZ2WWdEZE1lTDZseVpFMGU4SHROZUo4YWhIY0MxMnZFdjUr?=
 =?utf-8?B?YnFPeFplRjNTbWVPRER4SVJVMGUxYkNMUEJIZWc0WldnTU5MT0ZGS21La1VS?=
 =?utf-8?B?UXkwd1I5VUUzekxCZWg5ZWRuUG8rU2c3S3NVaVIwRzNnYzR6TEdmcnJmUDFm?=
 =?utf-8?B?Q3J6cHhybHR4TGZJNlFIYStYQVBWYzBNM2QrRzBjWko2NTFyNE1wZmF3cUI3?=
 =?utf-8?B?ajd3RjJFWFAyWW1lNTZoUnFJc1RiTERBMUt5dmJZT2ZzVmk4NU1vbHdRT2Ew?=
 =?utf-8?B?b3QwUkxMSmlpUko2Q2Q1bnNmWXg4VGg0MGo0KzJrNVlscmh1UVJxWXQ1Qmt6?=
 =?utf-8?B?Z0tZZUJacmMyeFoyS05Ec0pDNUp5WTQyZGw1NUlBVEFUb1l3TWVzQnN2VUVG?=
 =?utf-8?B?TElBVXFpTFcwMmNsRW1ncWU4WW9NWUNyQk5EWEY5clVFcndJTEVRRTZCZzkv?=
 =?utf-8?B?dzJ2S3pjNE1FQ2MvM0JKOGNvVFVtd2UvaEhTbkJwOTQvYjIrdDhJTTZYTXov?=
 =?utf-8?B?K0FMZmpDSG9tbXpKOUgrZDA2cDFWK21aMGFHY0tpdFJpaE9ldllaK25IUDl1?=
 =?utf-8?B?UmxNcTAvaDV5VlkyZXo0eHRQVGpJdW5kNGFiRm5sRUplc2xKQUhrMnZZcmNm?=
 =?utf-8?B?NWk4SlpKNmJmT3FpUTBIKzh0NW9Hemh2Y0Q4OW5JejR5Ym9OM2E3dC9LY1Ft?=
 =?utf-8?B?SGZYbk4xYU1jM3UrbXQ1Ny9XVFk0UXJVMDdmTkNnK0dLZTFTMkpQUHQ1TWpD?=
 =?utf-8?B?QnBOdHNBU1pRU1FkMEF3RWt3MHBSMDZTNDNpNUtBTmpIODV2cWVGTlA5TkJk?=
 =?utf-8?B?S2RsTmNYcmQ4VWRJRDc1c0dVeHBLcFQzV1Y5NUNRZGxyVUQ5Z0lXd2dRS0d4?=
 =?utf-8?B?U0dIRG5yZmtWV1YwaTE2d0V2cDRVNnJ5YXJISVdyR3YzZUxadkxwUnF2QXU0?=
 =?utf-8?B?YzY2R3R4VnlrbjdZcWVoN1huZ0I3ZE9BdHNSM0tpQkVCY2c2d0hqTFh2ZVNh?=
 =?utf-8?B?MzhMSlhhQ3BlVEdvaHB0dkdDMk5FdElBeWV1dDZ5Unl1VFFvbmpKQzNKd1Z4?=
 =?utf-8?B?K3pMUXZ2cnRGRHJyTUNmRVJFRkRqdUVrR0FOT2pFVVN5anZSNGxNZzFLUHY5?=
 =?utf-8?B?akxNOTdNY2RqY25IQ045clNQUWJPMXpOcksxUWJlWSt5OE9zdElFU3RhMzlE?=
 =?utf-8?B?NWxmdFVSOFJndHVBeEFSR2hVRWx2SUM4VHVWTk1tSmZ6c1AxSnZpbDErSjdH?=
 =?utf-8?B?YTJpL01pc1h3UFAyMXdpNURjS2w3eGU2N21DcWcrN2tDelN1a2I2NENzSDRP?=
 =?utf-8?B?MlhESW1VTk5WU0pkMDgvNDE2UVN5RTQ5cFg3Q2hMejU2bWlYbmsxVFBQbzdo?=
 =?utf-8?B?UDdLQmVNRVhTMXV6SFBodlZGK2FnY01rTm5YZkZvc1FoWmIra0hQSmthUmpx?=
 =?utf-8?B?VzNOQWVFMDJkcG9KY25NaEltejhsbWYvZGxGUExLbGdMOHpBZGtpdmRiNzds?=
 =?utf-8?B?VkxIVGUwN1JOTDd3SXFxN3NldXplUG5PUXJqQ0p4Q1UwV2pzU1pKd2pqMFNP?=
 =?utf-8?B?RlN5czViRHdNYXdGNFY0TDJ3YXpQQ2thTlNzMGI2NWE5bGp4UUkwUVRqTDIy?=
 =?utf-8?B?ci8xRmwvWnVNRk5xOVE3eXJFQ0pkUEpqb1JTRXdWQUdqak1WUmlJQ3ZkWWdM?=
 =?utf-8?B?anNnVUpTNXh3Vnpsb2d3NEplbm5vRk90YXNyVDlBN0ZJMy94RXo1TTFZR2pT?=
 =?utf-8?B?RkZXbWdkWUdZSC9JUUtOamdhT0NFRE1RbDYyVlVxQVF3OUYrcDJxUkdQbWF1?=
 =?utf-8?B?NkU0VVNBcThKejdFQW9lTXhDMEgzTWhldG12UkM2RFBkVDZJNXZnRkwrT01Y?=
 =?utf-8?B?dElPQ0lsSzM1SUZoaXBzOXFlOTIxTFpubzZZaTN5OGVhK3drQmcxbjJqckZh?=
 =?utf-8?B?YVlVaXg5ZjkwZ3FKbVdaZmlXdVFxeVdHb1BpNkg3L1I3T0UrYkd6emRPdlJG?=
 =?utf-8?B?Vi8zNkhSU3VjNCtpaXZEdG1VYmJncnJXeXkzbW5DVmM5VEFnVnNxcGVMMUx2?=
 =?utf-8?B?alB2RmxCTzdCUXVJSWw0VDBma0dWOGY0WU5QRDkzMVRyUWI1T21yYkp1bWFW?=
 =?utf-8?B?OEhscmRNc0hLRFdWWmU0MldPbFRTT3BrTmR1RGNoR2ZFN0d2TVhHQ1FYeXZq?=
 =?utf-8?B?VG5MRmExMWxNK1Y5L0s1eXVCR2pSay9JRDQ4REFLOVBLdjJFbklaUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cf34b227-18a6-4d29-d394-08df51ac233d
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6549.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 02:13:07.8977 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FvBZgGABWZ5RqyroQ/giPjIyfk6MeBUuWxGJBm30JfJShsKmT3YlrRyBIm8MhzPq/cUu9QXXYyz89+myuTJ79g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8750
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/2026 4:35 PM, Danilo Krummrich wrote:
...
>> D has no association with `pci::Device` at all so it can be completely arbitrary
>> and the checks here don't really serve any soundness purpose.
> 
> The unsafe contract currently requires D to be the bound driver, but we can
> avoid relying on that by checking the actual driver. I suggest adding the
> following methods to pci::Device<Bound> instead.
> 
> diff --git a/rust/kernel/pci.rs b/rust/kernel/pci.rs
> index 03b210a21cef..444a791ee534 100644
> --- a/rust/kernel/pci.rs
> +++ b/rust/kernel/pci.rs
> @@ -795,6 +795,34 @@ pub fn pci_class(&self) -> Class {
>      }
>  }
>  
> +impl Device<device::Bound> {
> +    /// Returns whether the bound driver manages DMA ownership.
> +    #[inline]
> +    pub fn driver_has_managed_dma(&self) -> bool {
> +        // SAFETY: The bound context keeps `dev.driver` valid and unchanged.
> +        let driver = unsafe { (*self.as_ref().as_raw()).driver };
> +
> +        // SAFETY: The driver of a PCI device is embedded in a `struct pci_driver`.
> +        let driver = unsafe { container_of!(driver, bindings::pci_driver, driver) };
> +
> +        // SAFETY: `driver` is valid and `driver_managed_dma` is immutable while registered.
> +        unsafe { (*driver).driver_managed_dma }
> +    }
> +
> +    /// Returns whether the bound driver provides an SR-IOV configuration callback.
> +    #[inline]
> +    pub fn driver_has_sriov_configure(&self) -> bool {
> +        // SAFETY: The bound context keeps `dev.driver` valid and unchanged.
> +        let driver = unsafe { (*self.as_ref().as_raw()).driver };
> +
> +        // SAFETY: The driver of a PCI device is embedded in a `struct pci_driver`.
> +        let driver = unsafe { container_of!(driver, bindings::pci_driver, driver) };
> +
> +        // SAFETY: `driver` is valid and `sriov_configure` is immutable while registered.
> +        unsafe { (*driver).sriov_configure }.is_some()
> +    }
> +}
> +
>  impl<'a> Device<device::Core<'a>> {
>      /// Returns the total number of VFs, or [`None`] if SR-IOV is not available.
>      #[inline]
> 
> We could also have a new type pci::BoundDriver with Opaque<bindings::pci_driver>
> having the corresponding methods, but that seems overkill for now.

I will add this in next patch, then dropped D from Registration::new and check the bound driver at runtime:

-    pub unsafe fn new<D: pci::Driver>(
+    pub unsafe fn new(
         pdev: &'a pci::Device<device::Core<'_>>,
         reg_data: impl PinInit<T::RegistrationData<'a>, Error>,
     ) -> Result<Self> {
-        const_assert!(D::DRIVER_MANAGED_DMA.is_some(), ...);
-        const_assert!(!D::HAS_SRIOV_ENABLE && !D::HAS_SRIOV_DISABLE, ...);
+        if !pdev.driver_has_managed_dma() || pdev.driver_has_sriov_configure() {
+            return Err(EINVAL);
+        }

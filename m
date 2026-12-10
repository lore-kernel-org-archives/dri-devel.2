Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09BBD606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 04:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HcMJaKaF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 648771120D5;
	Thu, 10 Dec 2026 04:46:32 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010016.outbound.protection.outlook.com [52.101.56.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A991B112231
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 04:46:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CaiCjOvKJGlXl+Cxej674zbl9NUXLIkDQ4P0AX6G5QcVnFEngGwJCWRvjrQv5zxKndneke2Kf7oVBPZyuF7s1P+r5HuVy6HVlsfN+q3XjkPUngh1JxXUG9yM7cl6mRfpYQUsv8k/kUk9MGx0X0I/gtb0zh901CggXd3+u08qCSD9gaFCnnla1qdG2gozmaHmW8xlmtF8i9hF19K9vOG3dYRgDQ/yrubLkwALRoNLBK9OhBAa8ZrmJfEt+INVzViFJtiNLnfYun8R/DNT7w5ER2fACFlRysPVVxYup6IQaeLWgLwMse0qyIeF8okQg6nipt1JdQAw4vyDPBJ2dKvWZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GrUtw7noppu9uixViB6HGVD6hEMBfcWqeh9KsHYAyos=;
 b=hIA7eU7oGEMT0ubYBZIMlDG/4r/UAI+BTCfsoZZ75waWFIBcpncND2en18LPuw2Xzg4O5wpgCD6eOCVz1gI1wwL80ycDCbvxVtZu2C6cQQsVC3GCPblf+KdFXbyaFcsyR+7l0Xt0p/o5/+DRkXVyNXeZHqEM7bM1EB2Q5YYNtv23sMNHjcB67SdcY3T1wRfheJvhMqPfhKsO2CgORWbmg5y/86AnnOQRGt0KCJaWLWE+eKuc8uwKl0ZpQtJOF036QhikM9K8Jb34ZVeUtlIBljCnp47m504NCCdy1pgKS+FZch8lIu3f/bO3vhsn+WnkrGUJ+z94VCp3WENs6PUJnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GrUtw7noppu9uixViB6HGVD6hEMBfcWqeh9KsHYAyos=;
 b=HcMJaKaFUGFfUsInozo5msBti7ad6UHdg/JEnUw1WcEsLyESV+V4rlTwqUiKlkuG2x2B07izy5xObNBEtBxPGoBI320l/VoJ0Ki+PsINH1tq9NG8RIojROCt8jO/Tr/hn+hErfnF7JNm6Wo92rvJJiY9/ZytTDT1KoWFBOcPHWGY10lE73bqnlhofcz4f0hGymOKXCfI6DWFVgUC0YR4CfcLIwIlkgFTxH6MOAUoGLtrd01XV4ip0JXeELFdDvFfj8V+bH/ViQxbT4sOucSlVKnh2u5aeU9CLaQP6VRvbz+di4VE1vGO9sXfD3bTmEuotfQGfP/IxbpA/Msa4nQw1w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CY5PR12MB6549.namprd12.prod.outlook.com (2603:10b6:930:43::6)
 by BY5PR12MB4322.namprd12.prod.outlook.com (2603:10b6:a03:20a::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 04:46:20 +0000
Received: from CY5PR12MB6549.namprd12.prod.outlook.com
 ([fe80::2cdd:a549:db13:202b]) by CY5PR12MB6549.namprd12.prod.outlook.com
 ([fe80::2cdd:a549:db13:202b%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 04:46:20 +0000
Message-ID: <da6e8cce-9759-48e0-9c05-9a803b0c1004@nvidia.com>
Date: Wed, 9 Dec 2026 23:46:12 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 4/4] rust: vfio: add PCI variant driver abstractions
To: Danilo Krummrich <dakr@kernel.org>
Cc: acourbot@nvidia.com, kvm@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org, alex@shazbot.org,
 jgg@nvidia.com, yishaih@nvidia.com, skolothumtho@nvidia.com,
 kevin.tian@intel.com, airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org,
 alex.gaynor@gmail.com, boqun.feng@gmail.com, gary@garyguo.net,
 bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org,
 aliceryhl@google.com, tmgross@umich.edu, jhubbard@nvidia.com,
 ecourtney@nvidia.com, cjia@nvidia.com, smitra@nvidia.com, kjaju@nvidia.com,
 alkumar@nvidia.com, ankita@nvidia.com, aniketa@nvidia.com,
 kwankhede@nvidia.com, targupta@nvidia.com, linux-kernel@vger.kernel.org,
 zhiwang@kernel.org, zhiw@nvidia.com, boqun@kernel.org,
 daniel.almeida@collabora.com, tamird@kernel.org, work@onurozkan.dev,
 jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org,
 dri-devel@lists.freedesktop.org, peter@colberg.org,
 "Liam R. Howlett" <liam@infradead.org>, linux-mm@kvack.org,
 Lorenzo Stoakes <ljs@kernel.org>
References: <20261204041727.4021092-1-xinmengs@nvidia.com>
 <20261204041727.4021092-5-xinmengs@nvidia.com>
 <DNELSF4CEQ1J.QYFLGJI7NZE9@kernel.org>
Content-Language: en-US
From: Simon Song <xinmengs@nvidia.com>
In-Reply-To: <DNELSF4CEQ1J.QYFLGJI7NZE9@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0167.namprd03.prod.outlook.com
 (2603:10b6:a03:338::22) To CY5PR12MB6549.namprd12.prod.outlook.com
 (2603:10b6:930:43::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PR12MB6549:EE_|BY5PR12MB4322:EE_
X-MS-Office365-Filtering-Correlation-Id: e69b40cd-c3db-47e7-1aec-08df56788882
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|10067099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|4143699003|56012099006|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: 4eb6YDxyJJsZUaF+V/3UFw0Qcv5hO+Sm8ORKnK1scyLLp/Xna6mhmh/B8f1sTQBoCgN4PSZ+hVFbd2Y1sdWQnC0fDbWrwv8OE7xmYyE47dFB731q/ZBWmfjj6chpbKmCPkghjXgiWCXBZ5NhhGhbg6CfMNWuYk+/FBqlRcdzCgwmGI5xInwZDSV5RUpWzDzo1jtdpOsbyO7yP+Zev+fCKkpIZojP75OcH0wx7Yi26SRZTiTBzzCXDwtS+QCHEHcdYotrEEAs8FBMPeOK1MpX2F1U+3FxJGNokmtnKvaBPAtwYrXQ8ZP/RQgImHl6jxRmvQAoKIumvDBh1GQiuj6/d1Kx5n8rOGaozKrMFd8y5qUsupAue/0Fkhhl1MIU4Br6LxzI5+VWc4YBmtmdhbXjEIq7XLPP+s7hTwkSd32y4JgrZG8a9k00/BvFLHDBus00gHqVr01D2E7lxY+XZ1sIktcCW0pEMg4uQ7gn2EosLx4GUy2dVE1RBf24DXN69q8fvVCUsr7hmoKlXzrjRBNEGv/0gOFjU6S/aB+LYDLfSN2az08JWHPjrbtN75/UghYT+dxRVyzeKTe1ceGozZhELVoCEn3/qFTMDyfg/YeU8CFo+/eUka22O/FYn/tDVhqM+RkZ2DdbcyWGZAIQZyNlXPhdD+DJ4EDI6jmIDN5zUi0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY5PR12MB6549.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(4143699003)(56012099006)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UXVPTWVibk5PNFNRUUp3YzZoRThHeCtLT21ESURYRmlzSFlybWVSdHEzcmh4?=
 =?utf-8?B?ZkhSVTRZQzlDMHZyUmd5c01FU0VjTWd5cDRmNGFsbE1Pcko2RmordVAvOFFE?=
 =?utf-8?B?Q2tkUDludmdSTHpmQkl1Uk9xVTFJM3JiYnFPWVdVaWNGVEE1SFZtZzJBQVJt?=
 =?utf-8?B?MXhXelc4ajdzYVBDZW5DbjJNZGZGa0ZHRlNCMm95TG5yK1dxQ1ZYb1BHTG82?=
 =?utf-8?B?RGJoZ0xLc3Njc3kzdit6b1Y3dkdEbVFMRnRnYnV2cTZjTjV1WUp2RnVtV05j?=
 =?utf-8?B?d1FNY0xxWlN0NFRzbFQ1Q2NmSUd5M2YrZlVTb3pVa1VJekM5eVp1Y1VlcWN5?=
 =?utf-8?B?YjZ6aXh6VlZOSWFqMmxsalp4SC90SjdUUFE0N2hMVUxzRk8yODB0clB1bm9r?=
 =?utf-8?B?MmIvZytnWnNLbUxUaGJZMXcyalY1cTFIWTJVTk9sY01HVXZ1UkgyamRSbWJZ?=
 =?utf-8?B?RlBmczR3bXA5RFFBTGRQS2VvUzlRWTA0cisyRDZQNDhSWDEzNDhIMXdEaERX?=
 =?utf-8?B?ekhrZlVWMVA3Tjc0QVlNcXplbE9XV2FCUms4K200S2s5M0ZPSEFRa0MraEFr?=
 =?utf-8?B?bGhYQmk4ZDFLL2V2S0wveDZzeExaNkNyL0Z5ZUVmd2Y5dDZaN3hwUmRsYUZQ?=
 =?utf-8?B?ZzhVUEZ6dmgyU0x2ejBhdnVDaWNML3FQcisvZnFJVjViSEtYK2pVVkZUQkt4?=
 =?utf-8?B?czBpMmc2eDVMWVFUOG14bGNiV2Z0eThrRENlTW5MaXh3MFRtMEN3QWtqdHNz?=
 =?utf-8?B?TlZpRzhxaHU4ZmhpdTdqQ052dmp2OEJUY3M1dWxMZmR3Um9vYWt6WHJxWS9S?=
 =?utf-8?B?Mk90ZG9meUwzZnl6MDkwSXc5TFNwRXlkc3l6eUJ1MXE0dTYyQzQxN1lrSFlX?=
 =?utf-8?B?b1A5WTFjdzlHaHg0UWtiUE5HK3RlbmlEVmpsSDAxR1RSaHY5STVEbzI1RWJo?=
 =?utf-8?B?REtEUzFrVWhiakF0MGQ5Z1YyWWg5MUUxQm1LakdwTnhKbGpGdDUyMi9NcjFC?=
 =?utf-8?B?d0tBR2IrWVBxa0l1ZEJaMkVtajlVTFlkVVM3SFRlSElsR1lWTVllK0FmVE9P?=
 =?utf-8?B?K3ZtZzI3MkU2UlRacXRvZnFMUHpNQ2w0VVBjb25sOW5yWGRWTHJ3cjZKNmJ0?=
 =?utf-8?B?emVxMU5hRENiRjF3WVhTYkd4Y2J5WTZmbVZhUDFyZWRtRUxYK29nQ3dKbUtC?=
 =?utf-8?B?NHRmU2dqQzQ0bDJ6TFNqMk4vdS9KazZWVHFjSHNTdWdLSDNIVjNPVUpZNHpR?=
 =?utf-8?B?VXZ2cnZxZlJTUjhHcnJmS2dZTGYzSExJaGJHb3RMS1lSZWs0SHNmNTUxNjhp?=
 =?utf-8?B?WmZCK05JZlpqZm5FVTRJTnJSK1ZzQnZ6ZUd2eWRTbXpPZ2RnMVdDWVpnSytE?=
 =?utf-8?B?SFVpZjc1WXVRUDYrS2QwQ01rWlBMWDcvZXQrTmVwaGhqNHRPMHcvOGtWbVFq?=
 =?utf-8?B?MDNtRWNtcytpNm11emJubXU5RkNyRXRZMlZsTlhZNjFLampQQkNlajVqSkZY?=
 =?utf-8?B?RHR2Tjd5N2VYWXFzM2JyVC9JZjRkSmNyRGRUOU51Z0dnMXpqZmRNUGZ0V1JQ?=
 =?utf-8?B?cncwM3BuZjN6V2x2ejVHOFZjR1c2T2krTnZGSFRSa1ZuNENFaWZkWGxRVVdL?=
 =?utf-8?B?QzVVdGZWaklqOE05MEU0UU1DYzlOMCtNT1phMkhFaGI5aGJ2RWJVaUk4eGtC?=
 =?utf-8?B?Zm52dGkzeDA3WXN4VXZCc0tncmltZkRmTi96VEZuNVFZWDV3V1lzbHFYR2JC?=
 =?utf-8?B?WDRvQUh0NW1FRzJJTEx2TjdmM25vVWhYQ2RVNCtsTGFyelQ1eFB2a0l6bTVB?=
 =?utf-8?B?dGdlNzJkUnBZU3c0L0xLK05yZUVySU9GeStmMzBKRHZQMHBjU2JiN3V1MW54?=
 =?utf-8?B?aGlNeXZKR1FFRmFsczFCKyswOGQ0VW82UGdES1ZpeC9HTUhIUnlsZkNFV3pV?=
 =?utf-8?B?TVJ0TjJJaFNueDhDTlNETWVoZ3BuUXBZcDNDS3RFQlJxL0wreFJnRWlwa0dJ?=
 =?utf-8?B?QlcwSGJHR1dPaFRqUDBTd3J6R0t5TzMxaXV6RFU2bllwMTM2aksrblM2dTYr?=
 =?utf-8?B?c3FzdlpEemZwZGtkSVRBbSszMTQ1bzVxVjU5aXJGUDJ3SEcyTmR2S2p6Ymlt?=
 =?utf-8?B?SmlOUzFrL1d6WlhIWkVwMkcvNmNvWWU1SEFoaWhWeVJiQmx0Rys3azUrYVhI?=
 =?utf-8?B?MzRpVU9OQU5jbFhDOUhCdk94SXJuR0ljS1g3cEdXWW4xVktYME5hc1hSVmpi?=
 =?utf-8?B?RjFVUm5jdWpTc3ZKaWRpcTZ5eEFGOXI2ZFA3M2JLZUtMYlBzYm5RM1JQVVds?=
 =?utf-8?B?dFdCdW9DWktYRXJPRlBHeUM3R3BSVXdPQzRoUzc1akJJRmZIL0FyZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e69b40cd-c3db-47e7-1aec-08df56788882
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6549.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 04:46:20.0545 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MAXbct80E5uglubTIgSNjYtWc0ZNyzm48CL8mX9y7o0+O9+Nt71Uw6duxc9Z2mWfLMtt0980gArZkYHQZA467A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4322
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/2026 10:25 AM, Danilo Krummrich wrote:
> On Fri Dec 4, 2026 at 5:17 AM CET, Simon Song wrote:
>> diff --git a/rust/kernel/pci.rs b/rust/kernel/pci.rs
>> index 078da469d98a..ae701027b101 100644
>> --- a/rust/kernel/pci.rs
>> +++ b/rust/kernel/pci.rs
>> @@ -459,6 +459,19 @@ pub enum ErsResult {
>>  }
>>  
>>  impl ErsResult {
>> +    #[cfg_attr(not(CONFIG_VFIO_PCI_CORE = "y"), expect(dead_code))]
>> +    #[inline]
>> +    pub(crate) fn from_raw(result: bindings::pci_ers_result_t) -> Option<Self> {
>> +        match result {
>> +            bindings::pci_ers_result_PCI_ERS_RESULT_NONE => Some(Self::None),
>> +            bindings::pci_ers_result_PCI_ERS_RESULT_CAN_RECOVER => Some(Self::CanRecover),
>> +            bindings::pci_ers_result_PCI_ERS_RESULT_NEED_RESET => Some(Self::NeedReset),
>> +            bindings::pci_ers_result_PCI_ERS_RESULT_DISCONNECT => Some(Self::Disconnect),
>> +            bindings::pci_ers_result_PCI_ERS_RESULT_RECOVERED => Some(Self::Recovered),
>> +            _ => None,
>> +        }
>> +    }
>> +
> 
> This should be a separate patch.
> 
> Also, please just make the function public and document that it should only be
> used from PCI and VFIO core code. Once we have the new build system pub(crate)
> won't work for this anymore.
> 
>>      fn as_raw(self) -> bindings::pci_ers_result_t {
>>          match self {
>>              Self::None => bindings::pci_ers_result_PCI_ERS_RESULT_NONE,
>> @@ -813,6 +826,32 @@ pub fn domain_nr(&self) -> u32 {
>>          // handle.
>>          domain_nr as u32
>>      }
>> +
>> +    /// Returns whether the bound driver manages DMA ownership.
>> +    #[inline]
>> +    pub fn driver_has_managed_dma(&self) -> bool {
>> +        // SAFETY: The bound context keeps `dev.driver` valid and unchanged.
>> +        let driver = unsafe { (*self.as_ref().as_raw()).driver };
>> +
>> +        // SAFETY: The driver of a PCI device is embedded in a `struct pci_driver`.
>> +        let driver = unsafe { crate::container_of!(driver, bindings::pci_driver, driver) };
>> +
>> +        // SAFETY: `driver` is valid and `driver_managed_dma` is immutable while registered.
>> +        unsafe { (*driver).driver_managed_dma }
>> +    }
>> +
>> +    /// Returns whether the bound driver provides an SR-IOV configuration callback.
>> +    #[inline]
>> +    pub fn driver_has_sriov_configure(&self) -> bool {
>> +        // SAFETY: The bound context keeps `dev.driver` valid and unchanged.
>> +        let driver = unsafe { (*self.as_ref().as_raw()).driver };
>> +
>> +        // SAFETY: The driver of a PCI device is embedded in a `struct pci_driver`.
>> +        let driver = unsafe { crate::container_of!(driver, bindings::pci_driver, driver) };
>> +
>> +        // SAFETY: `driver` is valid and `sriov_configure` is immutable while registered.
>> +        unsafe { (*driver).sriov_configure }.is_some()
>> +    }
>>  }
> 
> This should also be a seaparet patch.

will do in v6

Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 676E2606A323
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 04:51:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=H141tyou
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B982410E032;
	Wed,  2 Dec 2026 04:51:25 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010013.outbound.protection.outlook.com [52.101.85.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B95510E458
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 04:51:19 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rFGutBPGXjqQ01Nx91l8Mv3Zg85Z2LxaubBOO1UvaliDd5RBcebCukqzN3VmAHn39AeOZlBE39dGFwAHZ0ixbzyztO/QNZE/8kFwJ/DZFzpPzdFkd20C0YWjuY6vE8ITUBm4q0AWGHRXdCLNHxQc3E0c3FpUEgRdEy2OwMA1PvdPfQebODzEzjQgVFU/7u2ANgZ18M2OeP5wtCtpVC9P6m5cbIF9qcqISVarqT1VL/kLUfTpBDv1zSx0JNSWWI7/+yzHaEVk3KIZ14iY5p+YzZgR13XLf6+NMHE9QBUkk41y9ycVY3Akhr+Tq1SgL12/6FFlx6564CHPxuz2CEmC6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=plTVKAaHlN+lFEb6jwYvp4AIcXcV9DeONLVSrLcH8xo=;
 b=Eyli9Zn0yL13uIv9LdQORSG4seI27F4Qaqc9phi8Ip0b/j+jAG3qSXQl4wd8vxWaTCd69lQVBDgzpA1PN3NY1IZH89runocna3sdVmx7RGQo1Ut8NwYeHdOzry48i0Npozrv2owJbevp0EWKwuFw/KrQTZ+9IbCITKFs8ezvReqRycm5USzwXtawR+xbJjJfFBhU3k1sTvL9TkP/bbV6SLGf57iI3BQdEjihVi7KDLTnoEq3+SSMiNPV2xhTj36aokQ+fFrjRNiL40dScHXzxcsfDDCmqTk21RZTWcTWOXZYRgmF/VcTtqx2PTVeurCrbV6ix2ktUByD3tvhcoea3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=plTVKAaHlN+lFEb6jwYvp4AIcXcV9DeONLVSrLcH8xo=;
 b=H141tyouxzQLfznpioafdvj2qTzbsNcakwm1eWk5AN+HegcrUH3VL3bl6OyoqXFSnGX+k1tQRDE6nUP6s7RG4YnieCMVKuZT/A6i7+uNNqn8aHrFX0NRJpu4s4cAQMjZl0YLumbF/+sAGQNHIREl0IJDmbI2NLUWWUq58OMz0JUGPyAhjYEiTfrUhMP1rcok4avJgjJFH3rdr+BQ5mKfXLqPjMR3xdUi6C+sA2G4cTPudEPE7wWQtwog5cEDHqNOy+gcBAZ8mZqEmeH21ezsItOdns1c8EYuj9pyi03AhADayT9kb0t7jCoOXrPt0T6OI2fqxXrc/93QJwJXknMkTQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DS6PR12MB777192.namprd12.prod.outlook.com (2603:10b6:8:411::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 04:51:15 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Wed, 2 Dec 2026
 04:51:14 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 13:51:11 +0900
Message-Id: <DN9Z6DBPPDSR.25QMWRTUK129Q@nvidia.com>
Cc: "Alice Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>,
 "Simona Vetter" <simona@ffwll.ch>, "John Hubbard" <jhubbard@nvidia.com>,
 "Alistair Popple" <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>,
 "Eliot Courtney" <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v4 1/6] gpu: nova-core: gsp: add the r000 queue element
 header
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Danilo Krummrich" <dakr@kernel.org>
References: <20261201-nova-r000-staging-v4-0-de45770a47a1@nvidia.com>
 <20261201-nova-r000-staging-v4-1-de45770a47a1@nvidia.com>
 <DN9GHJNGXGDN.4VNE2XPYV3F8@kernel.org>
In-Reply-To: <DN9GHJNGXGDN.4VNE2XPYV3F8@kernel.org>
X-ClientProxiedBy: TYCP301CA0025.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:381::12) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DS6PR12MB777192:EE_
X-MS-Office365-Filtering-Correlation-Id: 44c61f64-f5da-452d-a8b8-08df502fe50c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|10070799003|22082099003|10067099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261022115727099003|261028144727099003|261009223027099003|4143699003|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info: cjLJZpouaJ0RnsFPQ5Zp4V1WZdAK3rwj2PFbSWbhV9EaOMYrhPoe03UiJ9n4bgh3iIZqmLTBa9nSHeFhKVYnZadht3R8KOmxDf03FGlxF5qFzrapDJO6E9w5A2Zhszm9Rj1A5KpLFG0++0yYXjRA0qWlNTDCOBspYpvCaxFgJ7HDYsu9fcsaRsjeYwL9hIWSGJTOLW8fGLzYLJB/2NljPxFJN+rSHXZ72hNswYrvMhCO8Ze2vTJdZP2vfxxGLwolS8UqJ+Yw9RssgulSn1xL9iCAUBsQac4Hsj+dNJ0aVOGdTUDM0CuJn8tFxS4q+3S/T3tyP9jQq1t5lhWlW+bf5a0OAAUOLIYYiPYapEg/8rsvomVREug9pbftHxsKRLtobJTDT6OHjr+MKEh5CPzJSijRHmUKgF24uHBF7WhffOb8pu5TOI2gw/TPb0LdMq/S9KjVgb2laT+jHo4XbjBUB5/kQcHGlxA6EdYcjPcX88Y7wZeDYt5rMhZCInTgPB0HZIZ0ycZ+mq3J4tcluS/5qrLj5AuD0xmb566FjcGdjq4VaFaBHx3LEVjdP2j4dOxUcyl2oKUaLLSIMzrDGIhzTXxeoStKlkk173sKHuxFzJojK5rjOwdpuRZpbNBb16+sPkNb6flKFORWfyUqeodkV+ShEKjEj+TpEkB7P+V7QlY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10070799003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261022115727099003)(261028144727099003)(261009223027099003)(4143699003)(11063799006)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VkRGREtWM1hkcVFyQnZlQitaN0lwYUhXUVFqYms5RHpQMGN0cFhMQjd4R21z?=
 =?utf-8?B?NGh3dHBMc0VnVmVoSGhiWXA2bktTcjJsNHpOQmJMckNGNExJWlBqT0tSYnNH?=
 =?utf-8?B?LzMzQTZLVmplTzRSYnA3MFQxMEQvOXNZR0J6TTg3endTbjNRSFJxWEVPdkxs?=
 =?utf-8?B?bFA4c1JId3pCbEdUVmhjRG1xbzJPNHg0NHQ5VldzQVJJcUVtWjRNVlJicWc1?=
 =?utf-8?B?dUpURUVxYzl6cEltV09vZTZRVkVIVkhYNUx2UWsyMlI4YkRXcEtmOGdZRW5i?=
 =?utf-8?B?V3Z4RzVOdmhOZGJEMGRhRjBIQXJKaUtsMGFMdVlIMGJHdDlWd0Z3VHVnOGph?=
 =?utf-8?B?TTg1Q3JtZUpxY05Yb0lzY2lGNlhybm1qYzVBaVRxcGI0bXRRVWdycHVOcHJE?=
 =?utf-8?B?SHN5cndHZ2Y5NUYzaWFGR3JpU1pxRmRjNFBMRXU1OURZQXl5bnNUdVlHOVBX?=
 =?utf-8?B?aDZKU0ZGWVBLVGtLK2RuNVJQcXB6KzlxTkUrS0JFcHEyRGNJMWI1TkUrZ1lC?=
 =?utf-8?B?UXFuclZyTmhJNUlVamV6eFk3enNNVUtjb1pOaFBuTjdoQXY1TTRsRnV2K0tI?=
 =?utf-8?B?UTFkRXVtTDRoY09GVDlDWVNRM2dDb0tORFliNGhFRHZ3dVFiSjBmMzM1dzNU?=
 =?utf-8?B?dDVwa0Z0UTdEd1ZsZytGVnhGbnE0bmhEUFkwd0w5QkNLaUwwalZ2RkI5dDZB?=
 =?utf-8?B?LzNVV015bjFDbHJ1U1laTGo3SC9NdVBqeE9yRjhMQUtLZDRleE83SWdMVGRI?=
 =?utf-8?B?SHhXbnMxRjdXSDJnbGQySlM5MVdyTEZ4N2dGTVpWeHBHNFhMKzRLdFZDVGd3?=
 =?utf-8?B?ZzNhTFFRTzJTUTJobExwa0szdUpKaERrRkEzZWVLMXFVakRkUU95UlFWVkFp?=
 =?utf-8?B?dHZrSUU5T3VXd2owY0RSeGJXZmJvVkJWOW1iWFRPN1ZGNmM5MU5XSCtmVTFQ?=
 =?utf-8?B?a2p3UXhUTHppdllTbG1rZTJPM3pPNFNveTdIdC9iR2NManBxZzY2NkdzY2FV?=
 =?utf-8?B?M1F6dVltRHVGL1BLYTZraXFPK1dvTVpqK0ljT2tXdUJpS1g4dkVyWTR5Zm93?=
 =?utf-8?B?OG1ndmQrUFV3VzFQV0FLNjh2cjdtV1p2YS9iaURQQmd1UEwxZUJoVHNIaDN1?=
 =?utf-8?B?SisxeGUyWlhtdnFLL2xJUCtTcG9YU2JnN05rOHB4R0dZdzJaT2pJbWlNcW9B?=
 =?utf-8?B?NXgvMHFPd1lOZEFpbjQ3VnE2a3NIWVNaZS91Y0Y5S1JTV25xc1NaczduSkFK?=
 =?utf-8?B?WlE5K095bUNDOTNqVEQ5ZGVhcHhuN2xmaTlLMk9LYXZWZGM2c3lkRm9kbkVl?=
 =?utf-8?B?S3F2RG9PTTErQ3o5L1c1Z3NOaEdZc3RtaWhJdzk4MjZsV2N6VXVnQll5QTUx?=
 =?utf-8?B?elNlMUg5NW5IRUJET0JIb1JSV3NCbFZtdWlnM2dHaHJ5VGhnWWxsSGdYMmd0?=
 =?utf-8?B?MUM4MldvV0xUVGs0bkVXYkFhdGd5dEpyTU91aVl6d2ZJd0svRnhjdlhYSCtu?=
 =?utf-8?B?ZzhaWGFKUUZRSUFWTHg1dFdRRmllWDcrVHdYRHZhTG1pY2c2QXRod3RXVjU0?=
 =?utf-8?B?UnBnVUVGY2dnV05YT2MzR01oeWJCeEliS3ZIeCtBRy9JY2MyMk5HV3krc1R0?=
 =?utf-8?B?bE5aUWZMT3lrb3hxTmhoU0EvWUdNTFlHTkNHU2VqYTdrNitVd0Q5VTZoS1Fa?=
 =?utf-8?B?T21nQmVRWjZnMUlkZEluR1kyNzlCV05jMlcrOVIzZnhCUDIvYjVtYkl3SGJq?=
 =?utf-8?B?REhmSThYVGw1bEVrczZEbDNlMjUrTm5oZVlNWFZjVS9tSkp6dXBlNFVZVkMv?=
 =?utf-8?B?V1JaeHJ6ekZCVUVSRFc0Mm1GMUlsM0FBN3NFOER3cm5yem9IZkRFNS9DQjE1?=
 =?utf-8?B?MEZvL1VDSCt6UEJxRTQ5YmFvVkJ6NThNamowUjRWTWRLNHZVcXpuSGE2K2dG?=
 =?utf-8?B?TFdyeHZxVXlsM0tmUkt3TTdyS3BObzZkU0orRmN4Zjc5aU1uUzJJdTJ1bDhW?=
 =?utf-8?B?NHhLekUreHBXd1NCbS9kSlRzc3o1czdMQVE4RXBFaGRpcVRhS2JRNFl0cjJB?=
 =?utf-8?B?aDJLemJVNUpybWN0Q2kyY1V1SktucUNnalhGYkgxZ2YrbDJ1b20wYWJsWXVk?=
 =?utf-8?B?OW1XMXprc0tQaWhOak1BWmx4YmFOeUREclJWSFF3R2F0RFZjWDIrRDRFQlBj?=
 =?utf-8?B?RURubFJsTUd3MVBrRnB2T1NQcFJqZFRUdDJlYnMrN3o0MFE0dnV2alRGMjFp?=
 =?utf-8?B?ZVMyVEVzM0F2bHBxcXFKOXN4b3hxd0xDK01qcm9RdUswUVVRTnE3dHd4ZUN0?=
 =?utf-8?B?c2xURGtWeFdTNng4NDYzQnpXRlpTdFo1VnJYOWxzVFFNaklZdysvWk5jQTBU?=
 =?utf-8?Q?pfDPqQpGZRY8FKqhw5UlJ6hHcyIIkGyDNflKLFMy/JLtk?=
X-MS-Exchange-AntiSpam-MessageData-1: YD4J8rALwPC7Kw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 44c61f64-f5da-452d-a8b8-08df502fe50c
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 04:51:14.8747 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zpdphkIempBgwoSUc0PjZHDk2aIQsJQQek85BON/SMQL1MUIH4MHSjXb7tULtvwGj/t7Q9xag4nI+SIewlUoQw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB777192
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 1, 2026 at 11:12 PM JST, Danilo Krummrich wrote:
> On Tue Dec 1, 2026 at 9:15 AM CET, Alexandre Courbot wrote:
>> +    pub(crate) fn validate(&self) -> Result {
>> +        if self.mctp_magic !=3D Self::MCTP_MAGIC
>> +            || !self.mctp_header.has_expected_version()
>> +            || !self.nvdm_header.has_nvidia_vendor()
>> +        {
>> +            return Err(EIO);
>> +        }
>> +
>> +        let element_len =3D self.element_len();
>> +        if element_len < size_of::<Self>() + self.message_len()
>> +            || element_len > GSP_MSG_QUEUE_ELEMENT_SIZE_MAX
>> +        {
>> +            return Err(EIO);
>> +        }
>> +
>> +        Ok(())
>> +    }
>> +}
>
> [...]
>
>> -    /// Validates this header against the expected NVIDIA NVDM format a=
nd type.
>> -    pub(crate) fn validate(self, expected_type: NvdmType) -> bool {
>> +    /// Returns `true` if this NVDM header belongs to a PCI vendor-defi=
ned message from NVIDIA.
>> +    ///
>> +    /// The GPU firmware only ever sends such messages, so a mismatch i=
s a sign of corruption.
>> +    pub(crate) fn has_nvidia_vendor(self) -> bool {
>>          u8::from(self.msg_type()) =3D=3D MSG_TYPE_VENDOR_PCI
>>              && u16::from(self.vendor_id()) =3D=3D Vendor::NVIDIA.as_raw=
()
>> +    }
>> +
>> +    /// Validates this header against the expected NVIDIA NVDM format a=
nd type.
>> +    pub(crate) fn validate(self, expected_type: NvdmType) -> bool {
>> +        self.has_nvidia_vendor()
>>              && matches!(self.nvdm_type(), Ok(nvdm_type) if nvdm_type =
=3D=3D expected_type)
>>      }
>>  }
>
> NIT: I find has_nvidia_vendor() slighly confusing, as it reads as if it c=
an
> legitimately return false. I think it should either be validate() and
> validate_type(), or define validate() as done by this patch and rename
> has_nvidia_vendor() to has_expected_vendor(), matching has_expected_versi=
on().

`has_expected_vendor` sounds good, I like the symmetry.

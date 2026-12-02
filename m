Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C23606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:30:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LeYsRyz6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4885710EA87;
	Wed,  2 Dec 2026 05:30:38 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013043.outbound.protection.outlook.com
 [40.107.201.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E6B6B10EA87
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 05:30:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J7m6nrEMrPqLIXdcxJMwXOj4D55D7Fxq3Y3Mf7/kd+1zv4H/lqK5bbIU6w/K+wkLeP2baBuiJIPYylfZYKZXv2omSgpGpFE2clEGOUWQwFSYMnGJdG54E84gxYNkrm8PSA6XiO+n81Kwt9hTcz7kpMJJ+UfyTaOTLkQ/QYaoLuXHoJS+6Hsgl2ZE+Rgenhd4UXahrppX1Ffd46WHCOiWVh5EAcNfueqSJEgVyaAQzECrycryzGwdf6+yKsUa6h/LZ/vHhBjmFwQF3bGLyjea4+d/IQhghD1uWnQ2sBJ3cE2Skb/AGwOENv//SoW+6ECuNQjb6yoBcoCpdHlj3pubdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E3bJGeQKln48IFExtsMGZIk/b29oSPW+77MOi4plc1s=;
 b=Jlozw9JuEjlFlnX7wIvURfnoDY1bq5D5Tv+Rvqri0+cuyFrkiINCU5h+QnElLKHvl4AVlqttA++8d8NZfjT2gMXCp2aMCif/FLX+nmc3LyxhFMNEMaVE4eWwvDFX1IyR9pCNoIUbqGa22IogCtGij7TnANAblvDn2guwal+UsliNWiVjV9UuuoUIpyZKDCt2UzxFiEAtGB2O7ty2880zt0kdf3SGMnAdm+RrUNxpfUsafrrnQHlWfdWwYTcscEx10m7FCIbPH/WArc8go/kJ1KerMosdlSfiPTD9+diDf098DqwVYzumBxhbrJxAVn2auiDDRrMQR5nobp67KPkJgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E3bJGeQKln48IFExtsMGZIk/b29oSPW+77MOi4plc1s=;
 b=LeYsRyz6wza/EG8UPajcGhKgTWMAuXGduTjj5mdcforUOJBx4/kdd2O6nnfdHmAQ2sNXte383HS+sCQnkSB20pl5MqBMcaBjGYxgpLCtzEJVaa/EtHzUpqicYR7U8M31yaxraioQjbQE4otM9lc7dVv6tTNxBoYEr5ONbcQ4zph/Htq4wF7lnwRDuUAT9gpqGIqIy9R+74xh5PX3JJKNJYNU6gO74MzXAevVkfgzA8Pj9tnAUGkMIO4zQJ6qp43+MqAs2fyS1mEfhoqZ81icibM0EVQxq376vt8YAlMvBMEjrs5zvaBas5tmjpRwVnoKOUp/rYS7VG5he/KOcxd+eA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN7PR12MB6862.namprd12.prod.outlook.com (2603:10b6:806:265::22)
 by LV9PR12MB9829.namprd12.prod.outlook.com (2603:10b6:408:2eb::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 05:30:27 +0000
Received: from SN7PR12MB6862.namprd12.prod.outlook.com
 ([fe80::32e3:f2df:4b2d:fc11]) by SN7PR12MB6862.namprd12.prod.outlook.com
 ([fe80::32e3:f2df:4b2d:fc11%4]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 05:30:27 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Alexandre Courbot <acourbot@nvidia.com>
Cc: John Hubbard <jhubbard@nvidia.com>, Alistair Popple <apopple@nvidia.com>,
 Timur Tabi <ttabi@nvidia.com>, Eliot Courtney <ecourtney@nvidia.com>,
 Zhi Wang <zhiw@nvidia.com>, nova-gpu@lists.linux.dev,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261201-nova-r000-staging-v4-0-de45770a47a1@nvidia.com>
References: <20261201-nova-r000-staging-v4-0-de45770a47a1@nvidia.com>
Subject: Re: [PATCH v4 0/6] gpu: nova-core: gsp: preparatory patches for the
 r000 firmware
Message-Id: <179618936548.2400334.8312107515579178185.b4-ty@b4>
Date: Wed, 02 Dec 2026 14:29:25 +0900
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TY4P301CA0074.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:36f::17) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR12MB6862:EE_|LV9PR12MB9829:EE_
X-MS-Office365-Filtering-Correlation-Id: 80b5cf7a-c575-48e9-ddd8-08df50355efb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|10070799003|23010399003|10067099003|11063799006|56012099006|261028144727099003|261009223027099003|261022105027099003|261026121527099003|261026140227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: 9dfMICCO6qDYpCwOu+0hrgY5VAh/LmfpdyD7JWpPXXJ+d89JLanGU1I2CnpBYVZfFUx47BbcOOI54C/IptR/pTFokRKxefikLqiNA62OISnja871qdD9hE9100pHFfWIBZ8n8JlBgwa4UNRU60+EN35RYOg5GO00DZggS69q7GtFUvu+eNi8h6s4L+IylReuVPf1Pe3Uv2I3SRuPirDVPFjjmNsTAwloCJTNLZZ6SnY12yAA7wJTjNiVG2UdkpJ4f23raM/2GQJFgsyh+wtZnPy2ySqkvLvmXp/2fGw9Y9fCFM2Un00nUtGi27JJCFUTUXq3p8MiPBhRSXE65uoFSAciIw3lKWd5TDywvFoB6Yl7VMPdwoTLK0VIiikOtJ7hydV4sbNVwgtp3dR83qlHrx2j1LNYFpR8V6u71H+frldNxq601QyrwUtinpqGGZ9N8UovrqV7l5xJlcaYBBwCcUc0dFPDhtuKwX7mIv98i1Zv/4k0ufACpX0WM9ewyKyMmN39MSVnBN3tz2uM9INnzpKePv3xlbvWM6k4FQOF32ANdM2S7ry+0eWMdnXIJvwXZQXwSAw7GckxHiP0XThDlRtePss9ZIiAZC9pmh38VFQk4NLyAM69mjTgUVMYuF/DT5FZxTWLnEWL++a3ua+3hxSOVBGzAEVqEPqRNkBUxio=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR12MB6862.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(10070799003)(23010399003)(10067099003)(11063799006)(56012099006)(261028144727099003)(261009223027099003)(261022105027099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dEFmWWNSV0xjWm41WDBONC9pNU8xbEVNbmZwWDA5UXpLNUlKSGt6dGhtaDR1?=
 =?utf-8?B?YWpVcEtOWEQzenhHdnFTWkV1aUp3ZkxMTTgzMzlRZFREWVdpODRhdGVhUWw5?=
 =?utf-8?B?VThPUW5vVzdGQ1NJbjh3N2pKWHFjdXU0TmsrMGdQZ2ErSkdPTFlBMGdQaHh5?=
 =?utf-8?B?U3JGTXJvcVY3N1lqNUhUSTdWTW1xK25zekNFYVNBbFMvNnpQRDZYZzRCT2tR?=
 =?utf-8?B?VzhMVngyRlA2alVmUi82L0ZxWHhiVHNDcDQ1bVBDTzl1OG5lb3BwWkdLZFlv?=
 =?utf-8?B?a1hNbHJ1eXkwUkNNQURjdU5aRzhtUXVBUG9kSHBpQmRjRE1IZGczMjl2Z3lv?=
 =?utf-8?B?MSt6RWRmUVlTQ3ZkYjZ3Y1djY3JNZVlZb2w5VkdsdlNoRWlMTnlTWWJDTUNo?=
 =?utf-8?B?MnU5OGpwbjgvYWpxa1ZCakx6K3QrbUZQcTRiN3hrT3hBVGhlZzFOOVpoSW50?=
 =?utf-8?B?elZjZ1VlcGt0ZTZ4MzVnTTBGeDhuYXExeTByQ2lYMFVpNUFEeGQwdGF0OHNS?=
 =?utf-8?B?cjk5U0w4SnVwcEd0Zm5Ba3RLVWNWTGpvVXhJQk1pTUhEWGxmNmtwdnZFejgv?=
 =?utf-8?B?QlFrUUVvQllHYW04OWIxZTZzTG5iODBSTVVWUk8xdmZiMTBvd09sZHNCY1Nh?=
 =?utf-8?B?WnJVUVRKaEt1aDZoMGxzSGhGd2pRZ0hKd0VHK3pLOFU2dDl1cHg2RFlMMEhL?=
 =?utf-8?B?dkJ1Q1ROQk5ZQm4zREllYndNbmQ3VWZWS2h1VGo4b3F0RDh3Mkl0WGd2aDNy?=
 =?utf-8?B?Rk90dUZ6MTB2OThwb1I5V1B6RE1LcUNSemdsZmJMbkEvY2g0bEU1MGEwLzVj?=
 =?utf-8?B?WGtEdjljeFVXUnVVNWlWSXpvb20xMktRZnVHaTNSazE0TUdaQjJBZFN6RDI4?=
 =?utf-8?B?enFac3pPNmJmcUUwc1A2ak5rbjQ0WXNvTElmVVpMS2FjY1cyVExhbU1Wb0V5?=
 =?utf-8?B?OXh2N1I0SEtVc1dKYzlaTW9ma3YxaWpXRzk4M3VPZERqT0w2VlY0aGNVTlBj?=
 =?utf-8?B?elQyYTd0b21OV2pyUUpQVXVBMVRzL2pqSTFKRE9hVFo0eTZaWVVXbmNNZFoz?=
 =?utf-8?B?NmFielVkZ1E2K0ozRWV5K0dLWGREVklxRzArV1FKZnNRbkgySUM2bk5nMTMr?=
 =?utf-8?B?dXk4emJFMGJHQnRLd1F2emFpNy93ZitzdStjemFRNFFMVUM5d0FEZitkemVa?=
 =?utf-8?B?aVduSUF2Sk1JNzhPakZQWVkvcExzanpDQ0RsaXNYdmlQejhvTkJhNVpGMkc3?=
 =?utf-8?B?V1ZpRmVwSTUvSk02L0d4S3FlRlg4V0YxTUpJbXUxZlkwa2NtUnQwMEhKdmJR?=
 =?utf-8?B?WW15bC9IWW1qcWgxSjk0clVYZUFhWkFjNmw5enBSUlBqcmJDM2JpbUdmYVN0?=
 =?utf-8?B?ZGkxSk8vNFpZWnQwakJiVUtoRS8waHdSK0FEZlBvWHR1cG9sYXc4OFc2eFJl?=
 =?utf-8?B?WTdiV3pHbE12WFlvUXRXRERicnJhQnZmWDVEbWJUSE5NUlA5QWtsVHJ1VU1J?=
 =?utf-8?B?VjhJOW5oYWlXL0xBc2dxTCt2aEN2Vy9oNXpFNlF4SlRubzNDNnBKcXNEK1A3?=
 =?utf-8?B?c0Z4a3BoUUxCcHZzbVZBc2NoRGxrK0RsY2tETk9YMkhVZTY2ZCswWnlxTDlC?=
 =?utf-8?B?eFF3YlhhYkQyc0RERDVpMkpxeEhaVG11WTNrcDJzWFBIMTQrK01lM0hDMDVY?=
 =?utf-8?B?Y1BKOEtvdWEvbkpLLzUrTmRwOFU0a0g3aWFhRVFuQ0NIcVZNQVJsVGRGdjRr?=
 =?utf-8?B?eHJ1bVF2UnQ2OXluR0VyNzJlKzhvaG4yR1VGalJkU0NNSU4vcDczcVIyTTRW?=
 =?utf-8?B?REx1ZW1GakhsWnJnYnUrSzZwNVYxK1VwSkVKSVU1ZFgzRVgxcWtOMDdXVzl4?=
 =?utf-8?B?TG9iWFZLTHl3Z2ZKdC9haEI2UjU0aG9iWnFOU1lYTXNra2kwVG5XUXhtN3Ju?=
 =?utf-8?B?RHR4L0pLSGQzRnAxSlpQWXpkbnJGU202MmxIVXRZV2dxWWVGcDFoWXluek9Y?=
 =?utf-8?B?OTFoWlI3VEZUdy8remJZcHYxQjAxZllRVXhBeThzOUtTRE5iSmU5VmxKcmJ4?=
 =?utf-8?B?MzNIaVVyWFA4YzY3Uk5FalJ1Vk5tNXJkaFkvRGdPWm1Dc1NVSkk3S0RBVExt?=
 =?utf-8?B?bklZRVV3dWkzN2dxaVB2VXQrVmhQbE9nem1qYzQ3aG5wQXV3cjJvcGZoV1B5?=
 =?utf-8?B?NDMxMEMxSFNhVkhKNklOdm9rNTBMVzFQVUpCbks2Q2QvVXlTK0U5ajhVYmRH?=
 =?utf-8?B?Yk9FQVRwMjgrVDVjbHdjdnRIVGRFcWh6T1hjcThJNlhkVlp6YkE2bXBwYk1F?=
 =?utf-8?B?bWNWQWFLYmdvWFl6cnlwOU1RdHNWa3ZOUTFMcGVMTm80My8xem4rcUpOY1li?=
 =?utf-8?Q?KfnyVNDq4rkh/30cBle7x/rnCYD4SVh2vTXYdjLas+WGW?=
X-MS-Exchange-AntiSpam-MessageData-1: TcSLPNQY+x3FPg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 80b5cf7a-c575-48e9-ddd8-08df50355efb
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:30:27.6028 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: S+7jkynrixu0zZE6T2KJathUvpCKfHNHeveWI5x1zzB/SVRcI1gdkbdrUojzvEOSRVZ2SWaDeUmvUA2ocvjxNg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR12MB9829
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

On Tue, 01 Dec 2026 17:15:46 +0900, Alexandre Courbot wrote:
> These patches come from John's series switching nova-core to the r000
> GSP firmware [1]. They do not depend on the switch itself, and both the
> rest of the r000 work and the vGPU series build on them, so I would
> like to get them in soon.
> 
> Patch 1 adds the r000 queue element header. It has no user yet and was
> previously posted on its own [2].
> 
> [...]

Applied to drm-rust-next, thanks!

[1/6] gpu: nova-core: gsp: add the r000 queue element header
      [acourbot: rename `has_nvidia_vendor` to `has_expected_vendor`.]
      commit: 87ab65b920f1fdc98d81f358c201d8bc9a61f413
[2/6] gpu: nova-core: firmware: tlv: add method to load the file referenced by a TLV
      commit: f537b3f2f3a189ed20461b18fa456349fbd0249c
[3/6] gpu: nova-core: gsp: logbuffer: add LogBuffers::init_arguments()
      [acourbot: rename `LibosInitArgs` to `LibosWriter`.]
      commit: 4131aba72ddafc5227b6397c2f9e6f0ef2b1eb2c
[4/6] gpu: nova-core: gsp: logbuffer: make LogBuffer generic over its size
      commit: b09a87b5d838473a7d3430ea83dd0ffd4aaaae87
[5/6] gpu: nova-core: gsp: logbuffer: add RetainedLogBuffers::is_empty()
      commit: db2ce8c19c9e1ca5b347be055e03ac33bd3ef35c
[6/6] gpu: nova-core: gsp: logbuffer: add LIBOS3 log buffers and state monitor buffer
      commit: bf3cac4a67a95ccd99763cf6e367fcbff93e0142

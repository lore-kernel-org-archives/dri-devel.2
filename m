Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AEC5606A334
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 16:55:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DcTbjEHK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B21610E2F3;
	Mon, 30 Nov 2026 16:55:32 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010015.outbound.protection.outlook.com [52.101.56.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F23D710E2F3
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 16:55:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=US0cff5t+tzH7noUrG8SIuLNMO5kXhQew1RNLZtpnKNk3NqVuUSBs5BpVE6NsCpkja8U9ODICX5mdUxzWE7Yyb+DkVMQEaxeTh0VgZTvpNJsWU3bjEOrFLqDz8AG1ZlKLfMtRB8oXfMcVESAeBsDIiioRBDdM7mreGA57MMZp7pENAFwN/BeRacWxgdvj+1VZDnv5335gOD0L3PNJyxWYbR0QW+hUR6LlZ4SpJqNhghGT4IgBE3iLjnjJO935Q02bgt8ADig+/534Dm9tnKPzAO4pTFUICVIGmoCumG1tD+Gb/jRF0xuAmJ7/90bUDwMUsFqVrRUObzhEeOxS77BSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Vig44YdQVyZSLlLiEenwDLcz2tbphdGmFAe3TRSUMGg=;
 b=SRDEm3054e4hX1pMjhX/m8uaXBJhBH1Kt3Xl9i+FCtcEQqMQTfuvzrCO8593kueFC4Hi7XM2cl9zJVH7uQgHz/uZM3DaSvSdAGnIktq2eXYARHYby2eZvMD9U1Wb860XqEi+7d5VjJaB1iiTREwFEM0j3hZfHZioDfBIumK8E3r9sasSkQvgx0QcE93hw3O8K4+5LOtUrxxc4FJp6K0V418xRnLNwvf3hcbf8WUBIXMNgYhd5EbWIOWIykds6Fzi2Suk1xWeTxz+d96Kmu2zywPeTpVPfRIGKtynwYwTq2dZSw+F7qhTeC0CaO9nC6zEg3hhP2Aqoq+gj5+ZZMJ0ug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Vig44YdQVyZSLlLiEenwDLcz2tbphdGmFAe3TRSUMGg=;
 b=DcTbjEHKNBoEqctlTOthecibrmnxhWy11J5r3jM7FIfVmGMms+YFdCjLKAy0ZeSFv0PVq2PHuEvOOR7XZ5oEr24d9skk346saqgcElOi/eMHODXvEFrgc2k7ntJdDff+5ZQJCmsFAjYE5+5uuAnZEp9kB1NaP8cbK4+l7xCpVEs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BN8PR12MB3441.namprd12.prod.outlook.com (2603:10b6:408:49::16)
 by DS4PR12MB999077.namprd12.prod.outlook.com (2603:10b6:8:2f9::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 16:55:22 +0000
Received: from BN8PR12MB3441.namprd12.prod.outlook.com
 ([fe80::3daa:c1f7:ba70:1121]) by BN8PR12MB3441.namprd12.prod.outlook.com
 ([fe80::3daa:c1f7:ba70:1121%5]) with mapi id 15.21.0615.009; Mon, 30 Nov 2026
 16:55:22 +0000
Message-ID: <cf1285c5-771a-43ea-9195-1cb1ca69f9e2@amd.com>
Date: Mon, 30 Nov 2026 22:25:16 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/vmwgfx: Fix UAF race between dumb buffer creation
 and surface unref
To: sashiko-reviews@lists.linux.dev, dri-devel@lists.freedesktop.org,
 zack.rusin@broadcom.com
References: <20261119190705.11305-1-jayapalashwin.nair@amd.com>
 <sashiko-outbox-223878@kernel.org>
Content-Language: en-US
From: Jayapal Ashwin Nair <jayapalashwin.nair@amd.com>
In-Reply-To: <sashiko-outbox-223878@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0104.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1d1::13) To BN8PR12MB3441.namprd12.prod.outlook.com
 (2603:10b6:408:49::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN8PR12MB3441:EE_|DS4PR12MB999077:EE_
X-MS-Office365-Filtering-Correlation-Id: 9fdf687d-1806-4034-20b9-08df4f02b8fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261022075727099003|261009223027099003|22082099003|18002099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: wICO+uGmivaRIHMpw3T0nzNfz+uM2rcDkgiPLTs1geeXRGW9YGi8bdq6CXotcjMvRcArDQW8e0VTwRL4hvq4pR6UOCDqdwgCGHbQvKd4PMpyK4nhjikKTU9l+er+v//X7cyfAyCsakdSw7NobU7FLfqvr0N/CXXkA515XdHVMjxo49uqbPmshqjRSKmPyEVMRH+mUPttwe0AWchnek24UUrQhMhtfZ3RCKQ6/q2jqmFcBHdSLzhcO9n6t8RSb9Oy5orVgVL1T8Bj46N9cjOFmnjtyxPeWLoF//zFcAemAe+Ew/hxz97NQ50ZgohVhSWA8XvlhFSdk/QlzXbp7jJBqIvFjKWSjWNtxEGUoq3YBKxr/nz0FxVDeJs/4ahWVf9/bmoP16MbeRJZskhaZ1/7qQk92ko4aj9ASJgD6y40xQz8dsNJDHRsMtH3dCv7T/El7uRfSeZCo4RWKN8xb8mo50hPu7VB3bqEb/dMQwfLDrPRZUixd+6z50dZDmwZsL5KMJq1nm+vKE2PcAio6SfoptoyKzYR59cU/6ZUJVWpqhZ3FLHT/RWTdNfmhvIOwfP7OMmOVxo/aM+kmJhEhrdwuFOnAYQkjSWb/vaPzT3A65loJKu+/MYL86hyCGXSdbClIagbYbPMIOrJpubNWJaWqSf7WJXVPg/eU3ZaPmDa9lc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN8PR12MB3441.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261022075727099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?R05KTHQvVGwySXZiVkY1NHY5RDF5NTZlUTUrWmhQS0ROSGFIMk5MVzh3dTRM?=
 =?utf-8?B?MDhkbGlCOHVOU2VhWjRobTZFSVZGYXFFaXdjZjh1dDgyWXR3Y2ZjWnBhdUVH?=
 =?utf-8?B?Q3BoMTRWZ1dBcGVIcXhNaTM0L2J4VDR6aHRockNIQ0l0T2NiNWVaSzZSU3VP?=
 =?utf-8?B?ZnlLYng1eWtzS3U4UUlsTmhYMk5QS3piTlRZZlQrRi9LM0JMcTYrRWVnbEVs?=
 =?utf-8?B?SXdmMDdGZ3laQWMyNlR2UTM1bGQ5cTc1ekYxTlJOZ2kyTzRTTFFIMk5sZkZR?=
 =?utf-8?B?S1lia09zVXRlR3p2UG92dFhwNEFzRmx0YVpOb1BSM1U4S1ArZ1EzbCtrblBp?=
 =?utf-8?B?cVpnNnBuc2NiRFJGTlhjOWRGSEVmeE5DNUkvNzBwNGJGd0NtZHkrb3EwVi9C?=
 =?utf-8?B?aW5YY0ZydHQ2MkEwank4bDY1TVU1b0ozN0FCT01CKzJXM1BteWluVEtDYUI3?=
 =?utf-8?B?VzBReDM1UlE5Tnh1OUhiMjNNbGZFOHdKOTNFYWNkRko2SlRGS1FCc0RtZ0dL?=
 =?utf-8?B?eGE4MU9kS0tsL2ZsdWRzb0lQTnZBT2dleDZXTGE0VEs4dStqWnk4RGQ0ZzJ0?=
 =?utf-8?B?Wjg5RERxdUkwdUg2d1ZKdU16d1VHbUxsT2JnUVA4ZUlJV3pWU1lZa3BSaklv?=
 =?utf-8?B?ZE5DejFDM1NqS1kxcDJLZlVIYlAvWjV6VlJKN3BFaVBDWXY0bElrTERSdExT?=
 =?utf-8?B?bjgvRDBLQ3cyS29sb1ZSclZZbmpNc1djYWZ0RW02VUdtelJ2UDB4ZERHTC9n?=
 =?utf-8?B?WjE3NWd0OW5OVkl2d0p3Nk54MlFOSWZZZEZ2bVIrNXhVMDdIYWJZNnU0MFRt?=
 =?utf-8?B?TFBQWGRXRTNaL3NSVWZkRFhLVTNTYkYvZ1E3ZkltQUVMSWZQZlR0OU5FUXhE?=
 =?utf-8?B?c0F2djN5a2ZIeVV5Y0FIREV2Vkw4TVNYdUxibC9INlRxR1ByaFRQT0lBRThB?=
 =?utf-8?B?VTh5cG15cFVVcHJJcGRNLzErcHJTcGhoYVhoSTRqSi9UYVVhWW9lK0hpam1V?=
 =?utf-8?B?YS9iYVdxVEYrc3pHL3pHZGZJTHBnejFtSFF3bE9hbUg1eER2ZENoRndUdVBM?=
 =?utf-8?B?aCtldmZDN0tFVXYzM1FGenNBbnhlMU9OZW1NTFV0UERNKy9NV1cycjdOcmdQ?=
 =?utf-8?B?OG1rNmNsTnoyQ3ppZGZQRVN0RFVSd1FSZFpnLzc2YmN1dTBGRlMvRHNNWWcx?=
 =?utf-8?B?WnY2VzFLZVBXbEM1Qk1UamMyN1FtcjZPaUtVU2dsa0twNTVpdW5UNEVmaE5M?=
 =?utf-8?B?K1VzY3FtcVdWTGlmWU5UNmg0NEl1d2NubjZ6NHdvVmRINlFMVFhHdmh1UlVl?=
 =?utf-8?B?ZEhoVld5akczbXJEQmFOd2RhekdXZTdOMzUvcm9aWUpPYzhvTVlyenhqenkv?=
 =?utf-8?B?a2pJMVZyL1ZnVktHYWFpKytBb3loTk9yaThzTWpGMm9scktVcFpLeVc5NTJG?=
 =?utf-8?B?c0J4N05YelEzNVIzQ2hjZ1c2L0hVL0p3QXFIK1dIVFpENDJDRGJBQXFic0xh?=
 =?utf-8?B?VndMMDIrSGFLcnhsb1YxYml2bkxFUTg2T2FjR3FET1lLNmlxV3ltSmI0OFdN?=
 =?utf-8?B?K1RKZkpZM1RkZmNJUzc0V091QllxcnZRNG11UnlaM3hPZTBuTTJ4aDZyOENi?=
 =?utf-8?B?d1g0U0VGdGxHVy9sV0pRbVlvV1dUdVpITS84UmpIWUtmK3ZCY2Y0QjA5UW9u?=
 =?utf-8?B?TngyamtVK1VHTXF0RG1qMWRQbEtlVXU0UzBQaVRmSjliTFVxYmNPckY3aGgw?=
 =?utf-8?B?R2hWZytTSTFHQ2VQNThjSUJySnU5N0ZZaUVmUVBVNmxCMHNIaElwVXhrYzNJ?=
 =?utf-8?B?NFU2OElxK0NLeisxdzh1OEp2UFU4enFHeEdiNUNKenJjVzZRc0VsODhocE04?=
 =?utf-8?B?LzZLaUR1WjhnNXdLelh1dUFpUUhCM0Z5M0FuMFlEcUkwT0xDcUFoMnF0Sk10?=
 =?utf-8?B?dm5jMTBWRE1PeERhbnU4eWxMT3dwMS9SN1NMVTQ2V1dIcFpWcHY1RU9BazY5?=
 =?utf-8?B?cjg4SE1HM2ZDKzhJeXU1SncwQ1lwY1JEMkVBQ2lqR0NRTTNKTGl0b2hlMFll?=
 =?utf-8?B?bDhyYmErSzhrcVdwemV4OHVvR3JrWkV0R2txMDViOG1lNFY0aUFEK0drUVhN?=
 =?utf-8?B?cS80U0lKOEV3aXFJOURZMzdEQWdXZDg4TENJZEVweGVWWGhWZXY5eDhpTFpS?=
 =?utf-8?B?a0J2TXFkR2ZIQ2lWQXpOYVV1MzdWYmh0OERscHp4amI3TnVoUkppL05JZ2lG?=
 =?utf-8?B?QzFXZ2dVdHNSRjJudzJud2d3Q0JmZ1ZZRzFFU2hCZE5NVDN6UWkzbmhvNFNi?=
 =?utf-8?Q?YRdVn9oEaCqnP/6Ndz?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9fdf687d-1806-4034-20b9-08df4f02b8fd
X-MS-Exchange-CrossTenant-AuthSource: BN8PR12MB3441.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:55:22.4031 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RuFU+ccAbLc4qto51axajDZgZ6YTTKoZ3/sxZ7j1SEpHhU7A2NVFIR03/Hs/kwRN
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB999077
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 20-11-2026 00:56, sashiko-bot@kernel.org wrote:

> 
>> @@ -2331,15 +2324,9 @@ int vmw_dumb_create(struct drm_file *file_priv,
>>
>>       vbo = res->guest_memory_bo;
>>       vbo->is_dumb = true;
>> -     vbo->dumb_surface = vmw_res_to_srf(res);
>> +     /* Owned by the GEM handle, dropped in vmw_bo_free() */
>> +     vbo->dumb_surface = vmw_surface_reference(vmw_res_to_srf(res));
> 
> [Severity: Medium]
> Can concurrent ioctls observe vbo before vbo->is_dumb and vbo->dumb_surface
> are initialized?
> 
> vmw_gb_surface_define_ext_ioctl() publishes both arg.rep.buffer_handle and
> arg.rep.handle before returning to vmw_dumb_create().  A concurrent
> DRM_IOCTL_MODE_ADDFB2 on arg.rep.buffer_handle can enter
> vmw_user_object_lookup() while vbo->is_dumb is still false (converting the
> lookup to a surface and dropping uo->buffer) or after vbo->is_dumb is set
> to true while vbo->dumb_surface is still NULL.
> 
> Similarly, if another thread retains arg.rep.handle via
> DRM_IOCTL_VMW_GB_SURFACE_REF_EXT and the GEM handle is later closed while
> vbo is busy, ttm_bo_release() queues vbo for delayed deletion with refcount
> 0 before vmw_bo_free() clears res->guest_memory_bo.  A concurrent
> vmw_gb_surface_reference_internal() can then pass
> &srf->res.guest_memory_bo->tbo.base to drm_gem_handle_create() after its
> refcount has reached 0.
> 
>>       drm_gem_object_put(&vbo->tbo.base);
> 
> [Severity: High]
> Does dropping res->guest_memory_bo's GEM reference here allow a
> use-after-free on vbo if userspace retains the surface handle and switches
> its backup buffer?
> 
> Because arg.rep.handle is published as a shareable surface before
> ttm_ref_object_base_unref() removes it below, another thread can retain the
> surface handle and submit SVGA_3D_CMD_BIND_GB_SURFACE:
> 
> CPU0                              CPU1
> vmw_dumb_create()
>   vmw_gb_surface_define_ext_ioctl()
>                                   vmw_surface_handle_reference()
>                                     ttm_ref_object_add(tfile, ...)
>   drm_gem_object_put(&vbo->tbo.base)
>   ...
>   ttm_ref_object_base_unref(...)
>                                   vmw_execbuf_process()
>                                     vmw_cmd_bind_gb_surface()
>                                       ...
>                                       vmw_resource_unreserve()
>                                         vmw_user_bo_unref(
>                                           &res->guest_memory_bo)
>                                           <-- drops GEM handle's ref,
>                                               freeing vbo
> 
> res->guest_memory_bo still points to vbo without a counted reference after
> drm_gem_object_put(), so switching the surface backup drops the last
> reference belonging to args->handle while the GEM handle remains installed
> in file_priv->object_idr.
> 
>> -     /*
>> -      * Unset the user surface dtor since this in not actually exposed
>> -      * to userspace. The suface is owned via the dumb_buffer's GEM handle
>> -      */
>> -     struct vmw_user_surface *usurf = container_of(vbo->dumb_surface,
>> -                                             struct vmw_user_surface, srf);
>> -     usurf->prime.base.refcount_release = NULL;
>>  err:
>>       if (res)
>>               vmw_resource_unreference(&res);
> 
> [Severity: High]
> What happens if DRM_IOCTL_VMW_UNREF_SURFACE destroys arg.rep.handle before
> vmw_user_resource_lookup_handle() runs in vmw_dumb_create()?
> 
> CPU0                              CPU1
> vmw_dumb_create()
>   vmw_gb_surface_define_ext_ioctl()
>     ...
>     vmw_bo_add_detached_resource(vbo, res)
>     ttm_prime_object_init(...)
>     vmw_resource_unreference(&res)
>                                   ttm_ref_object_base_unref()
>                                     vmw_user_surface_base_release()
>                                       vmw_resource_unreference(&res)
>                                         vmw_resource_release()
>                                           vmw_user_bo_unref(...)
>                                           vmw_user_surface_free()
>                                             kfree(user_srf)
>   vmw_user_resource_lookup_handle()
>     /* returns -EINVAL, jumps to err */
>                                   vmw_kms_fb_create()
>                                     ...
>                                     vmw_bo_surface(vbo)
>                                       res->func->res_type
>                                         <-- use-after-free
> 
> When vmw_user_resource_lookup_handle() fails, the err path does not call
> drm_gem_handle_delete(file_priv, arg.rep.buffer_handle).

It would only narrow the race with unref, as unref can still be called earlier and needs to be
paired with other ioctl calls before we call drm_gem_handle_delete().
But it doesn't harm to have the deletion.

These races seem to come up due to handles being installed before the object being fully initialized,
especially the ttm handle is causing unref ioctl race.

- Ashwin



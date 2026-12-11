Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92728606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 20:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F79uVAEH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F3CC810E9FF;
	Fri, 11 Dec 2026 20:10:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3974610E9FF;
 Fri, 11 Dec 2026 20:09:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797019796; x=1828555796;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=Rg3Ku+vWtH5QG7UcW3RiD3NFILjbzlW/1ogzw+Q6sQc=;
 b=F79uVAEHSOchzvksXKrTZ9/LC93HZSix6y9NTWSsimIMDJrK9JDXAWZR
 C43I3590s5aT1ExCUWi2ck+Badd1mx63YZ4ni3XfPGHkLJMKXaSaFWfh9
 AejkVFWGExoTEnybZx8SpQlaRERlW+UnxDBH4YT73gegxLyY3hv7jL+8V
 7EzBUw9rB6JfCfXm2agmnvg1/jFRmxSL4m52MN/keC9qLg72bs53LuEvg
 +JWvwx3LseFjt1fsUiDNn140ad5aWuKiTaruaAL35yDhvR800yZSO7KN2
 X1WCroj3DN3Ern4HjnXki8RgM2hmm7Mfwjg1eZNQWcHiMEBgZbajkYzjB A==;
X-CSE-ConnectionGUID: DXUUnbNWSbKaSyBWp3zP1g==
X-CSE-MsgGUID: Np8+iRXNR6qf3+t+wY+M0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5959801"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5959801"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 12:09:55 -0800
X-CSE-ConnectionGUID: /Lz4s9mfSTiz9rfpQcz5EA==
X-CSE-MsgGUID: tUiYXNo9QaipOQo54g4U6Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15966628"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 12:09:55 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 12:09:54 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 12:09:54 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.69) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 12:09:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ag9BJVfqGaHv453FACUmMR4XA2Y1RjfmBiv/BXOUGPjwmx4oPmUPHNvQtb59d4H9GkRZEp9qCqKXe1TyuGBh1xrqRlVAMnQfv25Chl//GqRDMrCE72kyMRXHQXfgsxNws73F/NAY2D9JLrEvWCI0pb4iIGQ0aIs+urDjYYeXSew3US+z8/4/Cd8I7zwXF063vPIf6X95qltKxEmEyJiPg4C69Nwi8/3qDCS1nwWSCES6VcrBX2vZGo8Du7X56jxxaCn7ynmQxHsSYFxe3m326ECp7K7TJipQbznmgJe2szmukupT0hY4fX5bC6skkCAyL1KSQBNLli685wS5ZLACtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BEJK9NLDyR330aqXhBh5V+IV2avVeXfWfTIH6kXp5cg=;
 b=OHIvQPIOREDREzI+Z0cNF8hmaBYhdAyaRNfYFz8URxUV6R4KLEnKy86cW6kJZetxhrlsM4cN092s3kHvrMAxG4rhJKGudv3jnodARPh1/AazDMYIoT2zKdLdEaRSnUFY0wggnLqelxCKspZ2nHzWRAbJlBZ6TQY2OTtMctCAPg/4d8meSgsHmk85FL9oMgHxsz9UT7H0EdyFlERuQ+jPTJqkPpo5mXwW7WEl6lPNfLD8nYJmx+uy90SfzicJRy35DYKVGWtQPtifOrilHRRiKvJAc9taILpBOxFRPd6m2pITV3xEentZvhZ/b3FhlDu02TDyWs0B/h+1LI6A98yfSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by FT1PR11MB683923.namprd11.prod.outlook.com (2603:10b6:170:24::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 20:09:49 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 20:09:49 +0000
Date: Fri, 11 Dec 2026 12:09:47 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
CC: <dri-devel@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>, Tejas Upadhyay
 <tejas.upadhyay@intel.com>
Subject: Re: [PATCH v4 3/3] drm/xe/bo: Put the parent BO and VM last in
 xe_ttm_bo_destroy()
Message-ID: <axxYi2At/t1mZziC@gsse-cloud1.jf.intel.com>
References: <cover.1797012992.git.sanjay.kumar.yadav@intel.com>
 <4fdbce1aca4e0fcc31f99255366e5ed9705e7254.1797012992.git.sanjay.kumar.yadav@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4fdbce1aca4e0fcc31f99255366e5ed9705e7254.1797012992.git.sanjay.kumar.yadav@intel.com>
X-ClientProxiedBy: MW4P220CA0012.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:303:115::17) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|FT1PR11MB683923:EE_
X-MS-Office365-Filtering-Correlation-Id: be8a3a33-3a40-40d0-87da-08df57c2b5a7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|22082099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|10067099003|261026121527099003|56012099006|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: ui5l1iWaByNHpT8zwCAH3U58gaV/vjF6FDTlqloXuNVIVuhQoKtLWF8+mudpkiRAb2iqaW6bCRc9ccSWwOCXDkayYS/vI9Tk5C6LI9j/zeIJbaGo1Jb0OZNhLlTfOU4KWvLnmqxw+b/X72zh69cwAzUvsVVQyepizzdIbIPFP3MqIMPdqVNIsioyepRvGR4Nb+8DsOLhKglefPIdle6GQUZketUSiOlGZnyxyqJzBxAg7Ue85G+tPrexYZWelzqCO3xEjN7NiLtQgIQqp+KeHmwNe7KAHPU2rTygwafBD7SovSut5RxfGDs3oQ+HUsxUICB0dSbiak5Vp2oeKfwihASTKmCohpBvCnzMM+Yh2v1Z/U2yuGyfjaPV8hRt5rJ4fF8b+RNi0xmtaOO5xBCnxoyJpeQYwQ33JeCIfsHXINcEKU9odjR4e3cbVaZcpH0us3HxBca1QHn3iw/m5REvZyzuj5uVMIOIQrdiAutZYEMo5ioJqEdH5ARfrNjxDOGvhZllL2Gd9jWvYLpiUMXBOnCDM1s4SRYc5P1CW7bbeT8ViTM0X1bGezBKgk2WVmdMdeXYcU7aGLuwyhaytq0B9ZMJUmNDZL41WSV8eYbkHKoz8CXmwjnxTWXbUvCk1t4sOlVh5pJ+vY2HTKceH67jNtuOYx6eUsgANwuf9aL+0yo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(10067099003)(261026121527099003)(56012099006)(18002099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?3RzU6CtpOhLWUSCPONqy3Gt4fdzvTkD+P2fGHwcjA02aQPoJYXym/cY3Ov?=
 =?iso-8859-1?Q?QzEhj/boMv4sHeTXkUnXHD0bXo30IJiBHtUqRAsQI3YcD6sFgmxP/WVrLl?=
 =?iso-8859-1?Q?lk1+rJEskawgpgPYutpH5OVV8YH44RYo3ZgX/BM83YQz7sv2tHSZA7b0T1?=
 =?iso-8859-1?Q?ftXTJVQmsqZTml7T2emgaHwvZ6RC4/YB1Iu5/ZQg+/JvFLxl6QFhcvYqnG?=
 =?iso-8859-1?Q?4PYzH/CRY9LgEzeYuXHXbOCJL95vHWpIppusJ2pZdi+jzIhmRoEHL2Kcii?=
 =?iso-8859-1?Q?fcuV9GsXfipqtWTMo+CeOvtziQfPxkTjegrmTgGwueoiH9kA+ocUb1VDsd?=
 =?iso-8859-1?Q?jNC10WlAQsKhtcgfQWPvJvtv/mzkjGndV3jdhRi9wpT421GZ2rhoO887/G?=
 =?iso-8859-1?Q?5QcuwiPvY+wv1BwaP4yod09jWqv1iFJnr3VQgqjf4j9JuDTjjq1OXVBYgN?=
 =?iso-8859-1?Q?JbVOv6XPpQpeBhYVx12QoL/jW+KG0PMQY5N94u/d/cS7NF9vfZXzKWbDht?=
 =?iso-8859-1?Q?xj86sXPFz/JmnWOLVF6bI0OqwO/1g09rbYOxAp6upKb53YnxkbsfepVR4E?=
 =?iso-8859-1?Q?fJBOyNzejFJ8YC9GA1wNkPSHJP6sfznbjr4EL1dcf0HvDMhHOhc6/k4MOv?=
 =?iso-8859-1?Q?/J18HgiaFplo3lrnhY9OUrypeZNjzdKSA/zc4LhAaFSqqrgOtqcVo5r+K7?=
 =?iso-8859-1?Q?eh632gDA3b4em1Bt5C2/x01x/25qMv8uMkGFzZdU/akLT0XxJOjjaN4C4U?=
 =?iso-8859-1?Q?q7WNsYiQewC7kchqVp1bwMSzknnArBZTorHtCzVajcmTbEQRcQdXV2+Z3d?=
 =?iso-8859-1?Q?GVtUbdvP/08iyXWEX3wwNLBDDS8g6LFECqFRSqeVfyTReIuCQ/tJ1ZT9hH?=
 =?iso-8859-1?Q?DxswXHAXP0wcneij+v7Fimegui+4iiZ2KEmdpuCPCMN7g1I1eB+eiviZQL?=
 =?iso-8859-1?Q?Aj54VYdHi2HKwYO9yB5aFaN+7wIrZ5HVwhQCvRi4Egu3wYEsrFnxmGeVUk?=
 =?iso-8859-1?Q?QksG5bCYTkE5K1YOr4vzdFB2/cSgoUfvkRQbXInYswIjCNoAhtkF6p8ds3?=
 =?iso-8859-1?Q?ZyvmUeSgWirFg6BcZ6BduMkSab902hxwIVN/Dr0O6zYhS9+AYNHIkaslH0?=
 =?iso-8859-1?Q?n4AKyAtTMgl07Z2JsXeRFH7RletgLCJbSoYs0iEwpNtdpPNAHnVmsl8vUA?=
 =?iso-8859-1?Q?Lj6NhMz8rTgGgv9o0SKRvf0MHeuep0pVuUS+cSCXgtgEevmfp1aiyTob+/?=
 =?iso-8859-1?Q?nhBT6dJm+FtSSXC1BjjMwCfygl2DL1UjS+u0t0YfmwucDzoox+F+ssRwqa?=
 =?iso-8859-1?Q?swUKYsI9F8PaRJ/N01ZrQ2Baj5VvPBm30w2XoK9jtf7oS6uEbgEpGaZfTG?=
 =?iso-8859-1?Q?Qfrd6WfKhOvy0qHsjDIDP+ohjz6UepxTvGaf6VLOWWFQd59zi4rhnoIZYR?=
 =?iso-8859-1?Q?EOl8wYlLz4ZHgGwLDdwtI4wAVdpg6g2YbvOSVdjxlktlTtxDnt4E/UV7tT?=
 =?iso-8859-1?Q?mROzXnu8BZRScOiEkIlEq/+n+t5T0nzjfUcp3MYik8K75KIUN/nePV6op6?=
 =?iso-8859-1?Q?cVIdAAGF3hsPrqlGe334Tlg7GCJHWsxZFetO3W/3rOI5hiFOqAK8jhIPsz?=
 =?iso-8859-1?Q?xZZtyHGgIGxSO9NVxK7cyNbq00vTAXcLYmD+n5XE6VSERMdOhZZ20Bu6g3?=
 =?iso-8859-1?Q?j679NkL4bv15k+MBa092a0rrH4EpGheacjsyGFnFX3N1QVrTX8+zT+Iyky?=
 =?iso-8859-1?Q?FWBwYvG//gKnNensgIxXf038D7Q8wy8EiAdrNhvCW454xtH9L/VrHnh7Ms?=
 =?iso-8859-1?Q?+RpCMbHJVrwSHU4E/E77/K4GYjHVVAg=3D?=
X-Exchange-RoutingPolicyChecked: SYRyYC4pNfgKFoy3reHDZwNKBwKlaKlcW7igMbF0rLzNWodYMbP/ujr5T3hDItBzRwC2MSa2sbeKHmAGlhhtgH5M2JjWCbNjIcf4/xxhVnTTSSQI87Tj3wcbTV62OmasGU1Dt3XIYIUl4wdHCzDoXQ/okkRpjdHS9ZgFspsOkCdwt+5CgWe4N+INqIOFF9alLf27OJ1Ipteju/CEscMKzyihcxQKu108dz5sjyZazwh603uSKrOgiW2I0ni6ZPcHwCL9OA4KI7V6iJlVhR7883da6z6s5Nsshde/uvDtJf6BwrdusbECda7EuKYTKVjXY6AmfNvNaiT/zehi0go7yw==
X-MS-Exchange-CrossTenant-Network-Message-Id: be8a3a33-3a40-40d0-87da-08df57c2b5a7
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 20:09:49.4154 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pnaQqHiS26VFwurFU1fC1QNBAeIEux2cDnD2JKMAP9CK11KIhEkF/jp9wyJQ1N5OfgFTtYCsHM60658e5qHM0A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR11MB683923
X-OriginatorOrg: intel.com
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 01:11:23AM +0530, Sanjay Yadav wrote:
> xe_ttm_bo_destroy() puts the VM and the parent BO before it is done with
> the device. Since drm_gpuvm holds a device reference, either put can
> lead to the last device put, possibly from another context such as the
> deferred VM free, while xe_ttm_bo_destroy() still uses the device for
> the vram_userfault lock.
> 
> Do both puts last.
> 
> v4:
> - Split out from the VM put fix.
> 
> Fixes: c2d72717e0a9 ("drm/gpuvm: take refcount on DRM device")

Cc: stable@vger.kernel.org

Same on last patch, but we can add those when merging.

> Cc: Matthew Brost <matthew.brost@intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
> Signed-off-by: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_bo.c | 13 +++++++++----
>  1 file changed, 9 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index c89b39b503fe..c098407286b9 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c
> @@ -2097,6 +2097,8 @@ static void xe_ttm_bo_destroy(struct ttm_buffer_object *ttm_bo)
>  {
>  	struct xe_bo *bo = ttm_to_xe_bo(ttm_bo);
>  	struct xe_device *xe = ttm_to_xe_device(ttm_bo->bdev);
> +	struct xe_bo *parent = bo->parent_obj;
> +	struct xe_vm *vm = NULL;
>  	struct xe_tile *tile;
>  	u8 id;
>  
> @@ -2118,10 +2120,7 @@ static void xe_ttm_bo_destroy(struct ttm_buffer_object *ttm_bo)
>  #endif
>  
>  	if (bo->vm && (xe_bo_is_user(bo) || bo->flags & XE_BO_FLAG_PAGETABLE))
> -		xe_vm_put(bo->vm);
> -
> -	if (bo->parent_obj)
> -		xe_bo_put(bo->parent_obj);
> +		vm = bo->vm;
>  
>  	mutex_lock(&xe->mem_access.vram_userfault.lock);
>  	if (!list_empty(&bo->vram_userfault_link))
> @@ -2129,6 +2128,12 @@ static void xe_ttm_bo_destroy(struct ttm_buffer_object *ttm_bo)
>  	mutex_unlock(&xe->mem_access.vram_userfault.lock);
>  
>  	kfree(bo);
> +
> +	/* Either put may lead to the last device put, so don't use @xe after */
> +	if (parent)
> +		xe_bo_put(parent);
> +	if (vm)
> +		xe_vm_put(vm);
>  }
>  
>  static void xe_gem_object_free(struct drm_gem_object *obj)
> -- 
> 2.43.0
> 

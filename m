Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B4D0606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 17:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YQzb0IJL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D741010EC4B;
	Fri,  4 Dec 2026 17:35:03 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 675B410EC4B
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 17:34:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796405696;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=bG8C7Da0lH6zHb5kZH5JOFNbeUmR0qjuxiMTjiXK3Ok=;
 b=YQzb0IJLmQKx7gHBPC/E2iBpGj7s1c/8cRLbwI8XV2UkDsneVdEMvAf+sDnhvpDaFY/EY5
 FHuFhcpRkc8PLLQThbhnFPaT55gwSJ4T8xWUvKQLLz9xuvU4mcHzAGorTeL3Ae+lLQ/LIs
 vJOwcDlJ1+tNkFmUPYr5L/iCqKjNpms=
X-MC-Rep: binary re single
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-606-Tlzwfqu6NnOcGlCRlq-cbQ-1; Fri, 4 Dec 2026 17:34:54 +0000
X-MC-Unique: Tlzwfqu6NnOcGlCRlq-cbQ-1
X-Mimecast-MFC-AGG-ID: Tlzwfqu6NnOcGlCRlq-cbQ_1796405693
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4ba01393800so7901235e9.1
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 09:34:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796405693; x=1797010493;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bG8C7Da0lH6zHb5kZH5JOFNbeUmR0qjuxiMTjiXK3Ok=;
 b=OXQuU+EFDC4uQS61FcdTWWgQhL+AcDC25DjZds7WQSx9ohhVZd+UPEk1O7ghpndNRH
 v8Rf01lJiJg655iDyPp8Z+xC0c0OnlLmgv21qcRGg8VREaljb/KS+fd6YOQB3l5RKMDb
 xgqQCPPayOwVrLmg235Rlw/9yE1RubeHl/U+k6QVj2/hkEX9n/kMBXUBZf/tOZPE8kvA
 lq+5GWxVq5/yg7xH7Vzp+iIgpVW30EJRzH/EtTt0DrgPGNscD/mCsFZktRAscD+d5u7S
 c1blA8oWtWZ+jzaqxZocOpXEIgUHW7KzjoJqyP7IWKXlIo0JWX2nJQ/4ebwZbCy2Qsto
 tY+Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFVFu4AGXAJ5jb94kQtIVYXyYsDrcvEFO+2iv/r0lkXVcBNGuovIWYHQWRqAPPbpbKUXYgwLNejtW0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+c/cAN3CvrlfU1/0+tS+HrvmsoWBdUd77uDEvcEBPxt5YhBFBJ
 jRS3g1yNjaovge3hYHsZUDhZxxo4ov4MiwPb0Zy24TivfC2b0m6pyxRl+nS1qavhl6qcEhFo70h
 dCo7edcMq/SIRM/59xj1pUfL1WMpqcu1TB0JbZQKM2JHnRKlS0LF2Qaj+zMjFyc12Jcg33Q==
X-Gm-Gg: AZFdTZeZ2AaO+hXGQBwrCSrc4Hy5y8YSdyQXynVVv/j8BYmvuiM53nO4zyn9QdFvhkk
 ZydoFZxOHypSpDgZM1Q9LuPdj0pSk5xTmYLdmuJeEgBaKXMtAsG88hibcxPruhFNxt0Pp4lg1i4
 8bn/wUxdsCoRVWDeVCBu+aKEM2BMc4HS+sKuCpyrFtWD0nVfAeK83EjCyfVDUiNdpozYzErPw37
 oxo8dUZvJ1Y98qhILuzsoz0nL2k0GTBVPgAt0A64plI4j+4gLMIhiXZxy8OSk/HbSe4RWaqPFP4
 C36aBJHOOAx5y09HaqHPcEsUh5mS/ayZFQMR5UX7e2gTMhMyUJLnOiUUu1vEYtxs+LQ3IiLJm6n
 eTITAHPl/DZCAJBMMOJxLertazgsZoq5tP8uV1hi11n3YIecDuHEkl+2lFkTgtiGdGqhHHh9hjX
 P8dkFSm3JtgxfKiLjNyWk/RRv8O6Cc6q/F2po09gHA7sk=
X-Received: by 2002:a05:600c:4712:b0:4bb:e561:ddb6 with SMTP id
 5b1f17b1804b1-4bbeb8bcf78mr59658985e9.6.1796405693125; 
 Fri, 04 Dec 2026 09:34:53 -0800 (PST)
X-Received: by 2002:a05:600c:4712:b0:4bb:e561:ddb6 with SMTP id
 5b1f17b1804b1-4bbeb8bcf78mr59658175e9.6.1796405692659; 
 Fri, 04 Dec 2026 09:34:52 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it.
 [82.192.128.231]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00daf7fsm183092195e9.13.2026.12.04.09.34.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 09:34:52 -0800 (PST)
Message-ID: <a468f149-fa46-48a1-9d90-07533793d9a5@redhat.com>
Date: Fri, 4 Dec 2026 18:34:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: linux-next: manual merge of the drm tree with the drm-fixes tree
To: Mark Brown <broonie@kernel.org>, Dave Airlie <airlied@redhat.com>,
 DRI <dri-devel@lists.freedesktop.org>
Cc: Alex Deucher <alexander.deucher@amd.com>,
 Alexey Minnekhanov <alexeymin@minlexx.ru>,
 Alistair Popple <apopple@nvidia.com>, Aric Cyr <Aric.Cyr@amd.com>,
 Arnd Bergmann <arnd@arndb.de>, Badal Nilawar <badal.nilawar@intel.com>,
 Bob Zhou <Bob.Zhou@amd.com>, Bommu Krishnaiah <krishnaiah.bommu@intel.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Christoph Berliner <caberliner@gmail.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Daniel Charles <daniel.charles@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Davey Hughes <davidralphhughes@gmail.com>, David Rosca
 <david.rosca@amd.com>, Dnyaneshwar Bhadane <dnyaneshwar.bhadane@intel.com>,
 Hugo Sales <hugo@hsal.es>, Ivan Lipski <ivan.lipski@amd.com>,
 James Lin <pinglei.lin@amd.com>, Jason Gunthorpe <jgg@nvidia.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Jia Wang <wangjia@ultrarisc.com>,
 Jing Zhou <Jing.Zhou@amd.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 =?UTF-8?Q?Jouni_H=C3=B6gander?= <jouni.hogander@intel.com>,
 Karthik Poosa <karthik.poosa@intel.com>,
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Linux Next Mailing List <linux-next@vger.kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <dev@lankhorst.se>,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Matt Roper <matthew.d.roper@intel.com>,
 "Michael J. Ruhl" <michael.j.ruhl@intel.com>,
 Michal Wajdeczko <michal.wajdeczko@intel.com>,
 Mika Kahola <mika.kahola@intel.com>, Mina Almasry <almasrymina@google.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Osama Abdelkader <osama.abdelkader@gmail.com>,
 =?UTF-8?Q?Piotr_Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Raag Jadav <raag.jadav@intel.com>, Ray Wu <ray.wu@amd.com>,
 Riana Tauro <riana.tauro@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 Stefan Ghetu <stefan.ghetu@nxp.com>,
 Stuart Summers <stuart.summers@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
 Vinay Belgaumkar <vinay.belgaumkar@intel.com>, Wayne Lin
 <Wayne.Lin@amd.com>, Zongyao Bai <zongyao.bai@intel.com>
References: <axLeo2bwFDarD6Wd@sirena.org.uk>
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <axLeo2bwFDarD6Wd@sirena.org.uk>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 0qcmS-vCvkonuj4_bcg29-VuBLSM2xmRmAv80A_RLeU_1796405693
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 16:39, Mark Brown wrote:
> Hi all,
> 
> Today's linux-next merge of the drm tree got conflicts in:
> 
>    drivers/gpu/drm/xe/xe_amc.c
>    drivers/gpu/drm/xe/xe_bb.c
>    drivers/gpu/drm/xe/xe_bb.h
>    drivers/gpu/drm/xe/xe_configfs.c
>    drivers/gpu/drm/xe/xe_configfs.h
>    drivers/gpu/drm/xe/xe_device.c
>    drivers/gpu/drm/xe/xe_hwmon.c
>    drivers/gpu/drm/xe/xe_hwmon.h
>    drivers/gpu/drm/xe/xe_migrate.c
>    drivers/gpu/drm/xe/xe_oa.c
>    drivers/gpu/drm/xe/xe_pagefault.c
>    drivers/gpu/drm/xe/xe_pci_sriov.c
>    drivers/gpu/drm/xe/xe_sa.c
>    drivers/gpu/drm/xe/xe_sa.h
>    drivers/gpu/drm/xe/xe_vm.c
>    drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
>    drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h
> 
> between commits:
> 
>    6b3ea5a07eac0 ("drm/i915/psr: Flush on cursor update also when not using Selective Fetch")
>    4247f4e2c10ea ("drm/i915/psr: Re-arm PSR after flush")
>    9bf9ced37e60a ("drm/i915/psr: Clear CFF state on flip flush")
>    87a841d8c0b71 ("drm/amdgpu: Fix VCE buffer size check for DPB and input surface")
>    d5900171cd258 ("drm/xe: Drop RCU list handling for VRAM bad-page tracking, use mgr->lock")
>    55d37e0c61553 ("drm/xe/ras: Fix sysctrl and drm-ras discrepancy")
>    7539edbca32d6 ("drm/xe/pat: Return error from xe_pat_init_early() on unknown platform")
>    c9d8ef7f6835d ("drm/xe/hwmon: Decode mailbox temperature as sign-magnitude")
>    d37dcdaa99b18 ("drm/xe/hwmon: Fix thermal sensor data handling")
>    f2a144e9891b3 ("drm/xe/hwmon: Add helpers to validate thermal sensor readings")
>    dbd199c775cbe ("drm/xe/hwmon: Handle unavailable memory controller sensors")
>    f8795bced27bb ("drm/xe/gsc: Fix NVL-S GSC compatibility number")
>    da475c094342b ("drm/xe: Fix build with DRM_XE=y and CONFIGFS_FS=m")
>    8801081e5991e ("drm/xe/gt: Use GT ordered workqueue for wedging")
>    402567ac0875b ("drm/xe: Drop xe_device_set_wedged_method()")
>    a890a885b982f ("drm/xe/hw_error: Guard csc_hw_error_work() with runtime PM")
>    031cc955b33b0 ("drm/xe: Move xe_device_wedged_fini() registration to xe_device_probe_early()")
>    b828d2b7326b5 ("drm/xe: Make xe_device_declare_wedged() IRQ safe")
>    1eb526467c96d ("drm/xe/pci_error: Flush GT wedge worker before bus reset")
>    c948839c2e81a ("drm/xe/amc: Guard xe_amc_work() with runtime PM")
>    fc0ba46fd8278 ("drm/xe: Access GT MMIO after pcode init")
>    74f1a6f03f2d4 ("drm/xe/xe_late_bind_fw: Fix firmware leak on missing manifest entry")
>    a17c5ed0dc715 ("drm/xe/pm: Apply tile workarounds after PCODE initialization")
>    3654a4d734df9 ("drm/xe/pf: Program LMTT directory pointer from each GT's init path")
>    c1234293de147 ("drm: xe: select configfs")
>    eaf4ff850d97e ("drm/amd/display: Seed boot clocks to avoid lowering pre-OS display clocks")
>    1ff6e3264ea63 ("drm/amdgpu: fix cleared PDE/PTE flag generation")
>    fff46a322847a ("drm/amd/display: Keep FreeSync flip timing across plane resets")
>    988ab04d773ac ("drm/amd/display: Add the AUX backlight minimum once on the custom curve")
>    808951ee16738 ("drm/xe/hwmon: Report errors using structured xe_log API")
>    72296e02b46a3 ("drm/xe/hwmon: Unregister hwmon before the device is unplugged")
>    825c746a7b35c ("drm/amdgpu: move tmz init into early_init()")
>    8836bd1f3e72d ("drm/amdgpu: keep the address of cleared PDEs with translate further")
>    6aa8bc0cd6f3d ("drm/amdgpu/gfx9: deactivate the KIQ before MODE2 on APUs")
>    9380796af998e ("drm/xe: Hold a fence reference while waiting for migration")
>    46addf0c61ca3 ("drm/xe/pf: Restore default PF scheduling on failed VF enable")
>    f892fb26089ef ("drm/xe/vf: Free preempt fences on rebind worker retry")
>    4051da01a5331 ("drm/xe: Unplug the drm device on probe failure")
>    3f6c98658ae92 ("drm/xe: Bump the LRU on a successful page fault")
>    a2b96a739d0d1 ("drm/xe/oa: Use the drm device address_space for the OA stream fd")
>    e825028ae19d6 ("drm/xe/sa: allow callers to specify interruptible suballocator waits")
>    d271007c14df6 ("drm/xe/configfs: Fix out-of-bounds read in parse_wa_bb_lines()")
>    69623df21da0b ("drm/panel: raydium-rm68200: Set prepare_prev_first")
>    f61b65abc9f41 ("dt-bindings: vendor-prefixes: Add shenrongda")
>    c4466d2c3e776 ("net: devmem: unmap dma_buf synchronously on queue uninstall")
>    ede1618064a9b ("net: devmem: detach TX bindings on NETDEV_UNREGISTER")

I'm likely missing something relevant, but I don't understand
how the 'net' commits fit in the conflict?!? they don't touch
any of the conflicting paths.

/P

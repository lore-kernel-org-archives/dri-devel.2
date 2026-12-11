Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DADC1606A334
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=R5YATxuz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4B76710E381;
	Fri, 11 Dec 2026 09:55:06 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 516DF10E43B
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1796982898;
 bh=8TFhOZuU2jsJcrm0jVjOVw+ATUq+tbotjEEsgDREWV4=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
 b=R5YATxuzpw6BJtdvNLYAxZlnC5eIc3nalsw11IRFAsMqzyevlup/iUrqlnahyPuSj
 G2y/K7koiilgFxgbY0cs3AXrdCeEBmniyS0J6b46huAjoH4FH9TK6zXgolXcPkVp3Y
 jvAk1MIZLAlou5vM7zp67vCxynB0NUtMGlDC3Cl4A9U2mbwnOhGzt+vm8F8f8Pwz9D
 jRJN8GytASq9smNX15VuzMltm8eZ3gQtsrHl8OhcM/jNFshiEEETFYEmt/9Nas1tdS
 LEKPCFY1FhOZAo1KePoUnHvOdrCIJsOvXL97ei/3oBlpeqXlhw00bR6cC2CRRGcJiJ
 2A3TcaDLJNhlg==
Received: from fedora-25.home (unknown [100.64.0.11])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: bbrezillon)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 646BA17E0620;
 Fri, 11 Dec 2026 10:54:58 +0100 (CET)
Date: Fri, 11 Dec 2026 10:54:48 +0100
From: Boris Brezillon <boris.brezillon@collabora.com>
To: Guangliu Ding <guangliu.ding@nxp.com>
Cc: Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 Xianzhong Li <xianzhong.li@nxp.com>
Subject: Re: [EXT] Re: [PATCH] drm/panthor: Serialize VM operations with MMU
 suspend
Message-ID: <20261211105448.4af81356@fedora-25.home>
In-Reply-To: <PAXPR04MB8350178CA666B1F60BC73B24F3532@PAXPR04MB8350.eurprd04.prod.outlook.com>
References: <20261210-master-v1-1-64ce344db99b@nxp.com>
 <20261210113316.74cb43b0@fedora-25.home>
 <PAXPR04MB8350178CA666B1F60BC73B24F3532@PAXPR04MB8350.eurprd04.prod.outlook.com>
Organization: Collabora
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 03:08:18 +0000
Guangliu Ding <guangliu.ding@nxp.com> wrote:

> Hi Boris
> 
> Attach related log when running vulkan cts on i.MX937-frdm, G310 V2 GPU.
> The CTS log shows a cache flush timeout first, followed by a WARN in __arm_lpae_map() during synchronous VM_BIND
> and an AS disable failure on the runtime suspend worker.
> 
> [243385.858886] panthor 4d900000.gpu: [drm] *ERROR* Flush caches timeout

I guess the first thing would be to figure out why this flush request
fails when a page table update is in progress. AFAICT, the as.slots_lock
guarantees that the VM eviction (as_disable()) and PT range flush
(vm_unlock_range()) won't happen concurrently. The rest of the PT
update logic is mostly about modify the PT from the CPU, so, unless I'm
missing something, there's no reason for it to cause a HW hang.

> [243385.866239] ------------[ cut here ]------------
> [243385.870960] WARNING: CPU: 3 PID: 6580 at /usr/src/kernel/drivers/iommu/io-pgtable-arm.c:370 __arm_lpae_map+0x4d0/0x520

This tells us that the map request was done on an already mapped region,
which would point to some sort of corruption (drm_gpuvm internal tree
not matching the state of the page table?).

> [243385.881746] Modules linked in: overlay wave5 mxc_jpeg_encdec wave5_ctrl coda v4l2_jpeg at24 snd_soc_fsl_sai snd_soc_fsl_asrc snd_soc_fsl_micfil imx_pcm_dma snd_soc_fsl_utils flexcan can_dev snd_soc_audio_graph_card2 polyval_ce rpmsg_ctrl snd_soc_imx_card snd_soc_fsl_mqs rpmsg_char snd_soc_dmic panthor moal(O) gpu_sched drm_gpuvm drm_exec mlan(O) fuse
> [243385.912882] CPU: 3 UID: 0 PID: 6580 Comm: deqp-vk Tainted: G           O        6.18.54-2.2.0-g7ad456843c63 #1 PREEMPT
> [243385.923738] Tainted: [O]=OOT_MODULE
> [243385.927306] Hardware name: NXP i.MX937 FRDM board (DT)
> [243385.932516] pstate: 60400009 (nZCv daif +PAN -UAO -TCO -DIT -SSBS BTYPE=--)
> [243385.939552] pc : __arm_lpae_map+0x4d0/0x520
> [243385.943816] lr : __arm_lpae_map+0x11c/0x520
> [243385.948080] sp : ffff80008ba93650
> [243385.951468] x29: ffff80008ba93660 x28: 0000000000002000 x27: 0000000000002000
> [243385.958679] x26: 00000000fffcc000 x25: 0060000000000f44 x24: 0000000000001000
> [243385.965577] panthor 4d900000.gpu: [drm] Failed to cleanly suspend MCU
> [243385.965889] x23: 00000000fffcc000 x22: 0000000000000003 x21: 000000018952a000
> [243385.972602] ------------[ cut here ]------------
> [243385.979609] x20: 0000000000000000 x19: ffff0000e46b6c00 x18: 0000000000000000
> [243385.979618] x17: 0000000000000000 x16: 0000000000000000 x15: ffff80008ba93950
> [243385.979627] x14: ffff0000e46b6c00 x13: 0000000000000cc0 x12: 0000000000010000
> [243385.979636] x11: 0000000000000001 x10: 0000000000000001
> [243385.984345] panthor 4d900000.gpu: [drm] drm_WARN_ON(panthor_mmu_as_disable(ptdev, i))
> [243385.991534]  x9 : ffff0000ec1b0e60
> [243385.991540] x8 : 0000000000000001 x7 : 0000000000000002 x6 : 0000000000000000
> [243385.991548] x5 : 0000000000000034 x4 : 0000000000000002 x3 : 0000000000000009
> 
> [243385.998822] WARNING: CPU: 0 PID: 37954 at /usr/src/kernel/drivers/gpu/drm/panthor/panthor_mmu.c:1782 panthor_mmu_suspend+0xa4/0x120 [panthor]
> [243386.005955] x2 : 00000000000fffcc
> [243386.200003] ---[ end trace 0000000000000000 ]---
> [243386.203218]  drm_gpuvm drm_exec mlan(O) fuse
> [243386.227223] CPU: 0 UID: 0 PID: 37954 Comm: kworker/0:0 Tainted: G        W  O        6.18.54-2.2.0-g7ad456843c63 #1 PREEMPT
> [243386.238512] Tainted: [W]=WARN, [O]=OOT_MODULE
> [243386.242947] Hardware name: NXP i.MX937 FRDM board (DT)
> [243386.248158] Workqueue: pm pm_runtime_work
> [243386.252255] pstate: 60400009 (nZCv daif +PAN -UAO -TCO -DIT -SSBS BTYPE=--)
> [243386.259292] pc : panthor_mmu_suspend+0xa4/0x120 [panthor]
> [243386.264787] lr : panthor_mmu_suspend+0xa4/0x120 [panthor]
> [243386.270272] sp : ffff80008c213bf0
> [243386.273661] x29: ffff80008c213bf0 x28: 0000000000000000 x27: 0000000000000000
> [243386.280880] x26: ffff0001ff033328 x25: 0000000000000008 x24: 00000000000f4240
> [243386.288100] x23: ffffab14b430a230 x22: ffffab14b4309db8 x21: ffff000085805800
> [243386.295310] x20: ffff00008404b800 x19: 0000000000000000 x18: 000000000000000a
> [243386.302521] x17: 3539333961623830 x16: 3030386666666620 x15: 3a35317820303030
> [243386.309731] x14: 3030303030303030 x13: 205d383136393739 x12: 2e3538333334325b
> [243386.316942] x11: 203a353178203030 x10: 3030303030303030 x9 : 3030303030203a36
> [243386.324153] x8 : 0000000000000001 x7 : 205d383136393739 x6 : 0000000000000000
> [243386.331363] x5 : ffff0001ff029408 x4 : 0000000000000001 x3 : 0000000000000000
> [243386.338574] x2 : 0000000000000000 x1 : 0000000000000000 x0 : ffff0000853e11c0
> [243386.345785] Call trace:
> [243386.348308]  panthor_mmu_suspend+0xa4/0x120 [panthor] (P)
> [243386.353802]  panthor_device_suspend+0x11c/0x154 [panthor]
> [243386.359288]  pm_generic_runtime_suspend+0x2c/0x44
> [243386.364071]  __rpm_callback+0x48/0x210
> [243386.367905]  rpm_callback+0x74/0x80
> [243386.371473]  rpm_suspend+0x10c/0x56c
> [243386.375130]  pm_runtime_work+0xc4/0xc8
> [243386.378961]  process_one_work+0x150/0x298
> [243386.383051]  worker_thread+0x180/0x2f4
> [243386.386882]  kthread+0x12c/0x204
> [243386.390193]  ret_from_fork+0x10/0x20
> [243386.393851] ---[ end trace 0000000000000000 ]---

Just to be clear, I'm not saying the extra lock is not the right fix,
but I'd like to better understand what's happening before taking a
decision, and those backtraces alone don't help much.

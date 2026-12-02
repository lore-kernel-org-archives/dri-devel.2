Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A52A606A327
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 16:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EFWGMdLG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 74BE210E5E9;
	Wed,  2 Dec 2026 16:43:46 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1668910E5E9
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 16:43:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796229819;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
 bh=NYowkPwBDZAIs53QxigYl6ohaABKNL880wbF2MmOV+Y=;
 b=EFWGMdLGLxkNOc4bfqulTIi0l5IBBQPdKsDoOUXSQPnOYJxB7fcMqwgW8japlTcA7pQG9f
 7WTLMPqkelBSFztwEKwizaF9CTlNCsOCZploXjbRcHQlILRHSTMUKmJ37SItxRmtt6/exr
 NQmZPCYwt4Svs0mDZoQTNy0sa4qyi2Y=
X-MC-Rep: binary re single
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-611-1D2zx9LsMj6cTwXk8qTmZQ-1; Wed,
 2 Dec 2026 16:43:34 +0000
X-MC-Unique: 1D2zx9LsMj6cTwXk8qTmZQ-1
X-Mimecast-MFC-AGG-ID: 1D2zx9LsMj6cTwXk8qTmZQ_1796229813
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C04DC186554D; Wed,  2 Dec 2026 16:43:32 +0000 (UTC)
Received: from mpatocka-thinkpadx1carbongen12.rmtcz.csb
 (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 257B23000398; Wed,  2 Dec 2026 16:43:29 +0000 (UTC)
Date: Wed, 2 Dec 2026 17:43:27 +0100 (CET)
From: Mikulas Patocka <mpatocka@redhat.com>
To: David Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Dmitry Osipenko <dmitry.osipenko@collabora.com>, 
 John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>
cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, 
 linux-kernel@vger.kernel.org
Subject: vblang timeout warning on a virtual GPU
Message-ID: <984e657f-33ef-7b9a-9927-2094f59e486b@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-MFC-PROC-ID: 6xhCfQX8yXDiYK1r4H6sMbmNsZS4glnmj0Qj2arohqg_1796229813
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=US-ASCII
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

Hi

I report this warning on the kernel 7.4.0-rc5 (it is a virtual machine on 
a host that has 7.2.11 kernel).

The virtual GPU is "VGA compatible controller: Red Hat, Inc. Virtio 1.0 
GPU (rev 01)"

As systemd-journald crashed at the same time, it probably seems like a 
timekeeping problem - perhaps jiffies jumped?

Some times after that, I also had systemd-userdbd.service failing with 
'watchdog'

Mikulas


[ 3900.490466] ------------[ cut here ]------------
[ 3900.490470] [CRTC:40:crtc-0] vblank wait timed out
[ 3900.490473] WARNING: drivers/gpu/drm/drm_atomic_helper.c:1927 at drm_atomic_helper_wait_for_vblanks+0x1ca/0x1e0 [drm_kms_helper], CPU#12: kworker/12:2/478
[ 3900.491901] systemd[1]: systemd-journald.service: Main process exited, code=killed, status=6/ABRT
[ 3900.498767] systemd[1]: systemd-journald.service: Failed with result 'watchdog'.
[ 3900.509380] Modules linked in: dm_compress brd xfs dm_bufio lz4hc_compress af_packet binfmt_misc virtio_gpu virtio_dma_buf drm_shmem_helper syscopyarea sysfillrect sysimgblt fb_sys_fops drm_client_lib aesni_intel drm_kms_helper gf128mul aead pcspkr crypto_skcipher fb font virtio_balloon button mousedev evdev fuse drm dm_mod drm_panel_orientation_quirks dmi_sysfs qemu_fw_cfg virtio_rng rng_core autofs4 btrfs xor libblake2b raid6_pq zlib_deflate zstd_compress sr_mod cdrom sd_mod ahci libahci psmouse libata virtio_scsi i2c_core scsi_mod virtio_net bsg net_failover scsi_common failover [last unloaded: dm_compress]
[ 3900.545016] CPU: 12 UID: 0 PID: 478 Comm: kworker/12:2 Not tainted 7.4.0-rc5 #1 PREEMPT(lazy)
[ 3900.550042] Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.17.0-10.fc44 06/10/2025
[ 3900.553106] Workqueue: events drm_fb_helper_damage_work [drm_client_lib]
[ 3900.555898] RIP: 0010:drm_atomic_helper_wait_for_vblanks+0x1d2/0x1e0 [drm_kms_helper]
[ 3900.558308] Code: ff 84 c0 74 89 48 8d 74 24 10 4c 89 f7 e8 b6 cc f6 e0 45 85 e4 0f 85 37 ff ff ff 48 8d 3d 06 8d 59 00 49 8b 57 20 41 8b 77 70 <67> 48 0f b9 3a e9 1e ff ff ff c3 0f 1f 00 48 83 ec 28 4c 89 74 24
[ 3900.565221] RSP: 0018:ffffc9000081bc00 EFLAGS: 00010246
[ 3900.566078] RAX: 0000000000000001 RBX: 0000000000000000 RCX: 0000000000000000
[ 3900.566459] RDX: ffff88814ca05d28 RSI: 0000000000000028 RDI: ffffffffa0725100
[ 3900.566790] RBP: 0000000000000000 R08: ffff888277f1ac80 R09: 0000000000000001
[ 3900.567098] R10: ffff888277f1aca8 R11: ffff888277f1ac00 R12: 0000000000000000
[ 3900.567455] R13: ffff888141bba500 R14: ffff888151129c30 R15: ffff88814f3e0040
[ 3900.567786] FS:  0000000000000000(0000) GS:ffff8882f2428000(0000) knlGS:0000000000000000
[ 3900.568136] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[ 3900.568386] CR2: 00007f6960e1aa7c CR3: 0000000001e19001 CR4: 0000000000370eb0
[ 3900.568678] Call Trace:
[ 3900.568801]  <TASK>
[ 3900.568902]  ? __wake_up+0x50/0x50
[ 3900.569054]  drm_atomic_helper_commit_tail+0x9c/0xb0 [drm_kms_helper]
[ 3900.569339]  commit_tail.isra.0+0x101/0x160 [drm_kms_helper]
[ 3900.569583]  drm_atomic_helper_commit+0x14b/0x190 [drm_kms_helper]
[ 3900.570031]  drm_atomic_commit+0x95/0xb0 [drm]
[ 3900.570245]  ? drm_plane_create_color_pipeline_property.cold+0x26/0x26 [drm]
[ 3900.571319]  drm_atomic_helper_dirtyfb+0x1a1/0x270 [drm_kms_helper]
[ 3900.572395]  drm_fbdev_shmem_helper_fb_dirty+0x44/0xc0 [drm_shmem_helper]
[ 3900.573416]  ? _raw_spin_lock_irqsave+0x1a/0x20
[ 3900.573967]  ? _raw_spin_unlock_irqrestore+0x19/0x30
[ 3900.574280]  drm_fb_helper_fb_dirty+0x1c9/0x3b0 [drm_client_lib]
[ 3900.575153]  process_one_work+0x193/0x370
[ 3900.575816]  worker_thread+0x1af/0x310
[ 3900.576397]  ? rescuer_thread+0x670/0x670
[ 3900.577000]  kthread+0xfb/0x130
[ 3900.577513]  ? kthread_affine_node+0x100/0x100
[ 3900.578208]  ret_from_fork+0x18b/0x270
[ 3900.578790]  ? kthread_affine_node+0x100/0x100
[ 3900.579473]  ret_from_fork_asm+0x11/0x20
[ 3900.580070]  </TASK>
[ 3900.580424] ---[ end trace 0000000000000000 ]---
[ 3900.582440] systemd[1]: systemd-journald.service: Scheduled restart job, restart counter is at 1.
[ 3900.587865] systemd[1]: Starting systemd-journald.service - Journal Service...
[ 3900.690218] systemd-journald[7193]: Collecting audit messages is disabled.
[ 3900.692901] systemd[1]: Started systemd-journald.service - Journal Service.

pro 02 13:37:17 systemd[1]: systemd-userdbd.service: Watchdog timeout (limit 3min)!
pro 02 13:37:17 systemd[1]: systemd-userdbd.service: Killing process 401 (systemd-userdbd) with signal SIGABRT.
pro 02 13:37:17 systemd[1]: systemd-userdbd.service: Main process exited, code=killed, status=6/ABRT
pro 02 13:37:17 systemd[1]: systemd-userdbd.service: Failed with result 'watchdog'.
pro 02 13:37:22 dhcpcd[511]: ps_root_recvmsg: Network is unreachable
pro 02 13:37:22 dhcpcd[511]: enp1s0: failed to renew DHCP, rebinding
pro 02 13:37:22 dhcpcd[511]: enp1s0: DHCP lease expired


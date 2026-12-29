Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66E90606A68E
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=pmvvI3w8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0CB0D10E8A2;
	Wed, 30 Dec 2026 10:09:07 +0000 (UTC)
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com
 [74.125.82.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A6E8610E117
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 17:32:41 +0000 (UTC)
Received: by mail-dy1-f182.google.com with SMTP id
 5a478bee46e88-38ac3fbf066so878972eec.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 09:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=asu.edu; s=google; t=1798565561; x=1799170361; darn=lists.freedesktop.org;
 h=subject:cc:to:from:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ifeZr6bDHO38cgmivv9TQ7kJ3t1FOPmRNrT+jTHRnR8=;
 b=pmvvI3w8hUS2kq4pQOE4NBi6+YMiruiILa1WMAPo/veOBsvpvrE42Bv4MfNVMVBrBm
 y9vPCTIt0qJGsBsuSQuQbQyxaC3/CkP6fSnddc3sbVfUIuFik39ZADEBRPzqVJDXprjV
 l1sJVwgeaAbgWrcX0jVNyP8HY8hazdTkYh7TapICkV3AR0BliCluTypI3OJG4iJqqJFy
 iAx7ePMCuXUI4R1dtbqtfX0Op/iw3yNxqag97ab8R3t71Z4psEPfUIDUYmrZOlsXa1nQ
 SN2oXMrmIsmf3rKDc/toFfjaN4mKAZ1p/uQxJ1zjTpRRDcRPkVkYopl5EmSTewepNnQM
 6qtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798565561; x=1799170361;
 h=subject:cc:to:from:date:message-id:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ifeZr6bDHO38cgmivv9TQ7kJ3t1FOPmRNrT+jTHRnR8=;
 b=yBk37C7Diu/S20JJY9zAkmMqUmNXoaafClp446WLN2vjk5RFvliiJ0EUbh1IVYnXKw
 IkxRsFGzD6Z+S7iK67ZPxJPr4wybozjy1wQKGQtO68t3uS0ARbV1I1u2ip6gIuAHjkNs
 x48Ftvmud5UnBbDFG1a7M60P0w0oHhhjVdWWrzlgoBuoIoYS5tNi5tpTGNIP6spM1xAh
 bgHAXrPT7PWgiuDPPlruFNDnElxBKraN24+8Qvw/WnePGsumJdY5agUR0aWdFBHKhcs/
 ll6hLsc46s9xwIJzJ5Y9vnrhXoxzbdO/Si0KWLROABqLLow7OjGT3uTXglnBS9tRWl/M
 MMHg==
X-Gm-Message-State: AB4q+uFZ7ZuT1A2Ri4ynNLQpg52RM+CyuS8By6KBnTCEfQvoZMGCdS1s
 UD92hdMdaB8A0PqU6iC1QX4YLiyzqcLJZwJhNdtRYysDsyY7huHgQSI2ZQthLOUw0w==
X-Gm-Gg: AZFdTZfZItXsO2Eq7GvG5cl7ZlfJ8uNEiVRxTqEGH9JBXWGcJafke5oQqvEuYWN3Y5C
 oukqjMr9acLkhOZes7jsJXF4tyVXrOOFYA4HHj5dE9JJMUt6nVqF/7WqsQDjaje4LRF3/d3RqmJ
 TFdZ15A6DntMpjkHFysmGt/lTxGAHce5GokjZKtzisQoz9fVWlHflvYSyXmvyajZSqD1y2Gl0Rp
 0OWEZ+YpQSt6oXcngwjrUBb20ZsnK9WUbejBJ/bEl/knh0GBcGefBdlJm9eThCh7J8IuIkkC21I
 jyVM4bjd4Eja7LcI6xBfeKez7bV4ml66PJ3f4luM7He/8jjnRkNAj8YN4lZG1PtzmjaXB8TpgOf
 rDVp66LpWsLeSSitksYbeFuTx0e1gRrMLxxpf6MxezX2rtPNt5a/F0ZSXMpaKxi72SrS790BaYk
 WTsRoKT4UCdc28ZOI6uhPH5YnhTd0Exa1W+9VWWkS6nO0NutOJNZIdqUvqxOuZtGdt8IyI4rhpD
 aOAarbZbcYx3wgVoiB5qeqwQ3fgP2ia4q5OgQYyXrRqz2jqK4V2TF002ln5CLmjHNLzsjLDBvpb
 uZ6UHZBwk+rvEhjEmpECqNyrsulQIwZC
X-Received: by 2002:a05:693c:87c2:10b0:38d:33a3:754b with SMTP id
 5a478bee46e88-38d33a383edmr18847027eec.2.1798565560544; 
 Tue, 29 Dec 2026 09:32:40 -0800 (PST)
Received: from 10-drm-crc-control-source.eml
 ([2607:fb91:4185:7cd1:bff7:70cf:507c:7bf6])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d3ca39f9asm34300894eec.19.2026.12.29.09.32.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 09:32:40 -0800 (PST)
Message-ID: <6b33eeb8.bc94a33c.65362.2959@mx.google.com>
Date: Tue, 29 Dec 2026 09:32:40 -0800 (PST)
From: Rahul Priolkar <rahul.priolkar@asu.edu>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org
Subject: [BUG] drm/crc-debugfs: crc_control_show() can read a freed source name
X-Mailman-Approved-At: Wed, 30 Dec 2026 10:08:35 +0000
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Hello,

We have identified a use-after-free in the DRM CRC control file. When
the selected CRC source is changed concurrently with a read,
crc_control_show() can access the previous source name after it has
been freed. We used the vkms driver; the test requires privileged
access to debugfs.

We reproduced the issue on v7.4-rc4, v7.4-rc5 (fe6ff8d5d675), and
v7.4 (87b69755cfd3) using x86_64 KVM guests. On v7.4, KASAN reported
32 use-after-free reads during a 60-second concurrent run, and none
when the reads and writes were serialized.

The v7.4 trace below shows strcmp() reading one byte from a freed
eight-byte region in crc_control_show().

[   68.720543][ T5136] BUG: KASAN: slab-use-after-free in strcmp+0x8a/0xc0
[   68.720547][ T5136] Read of size 1 at addr ffff88802b43e6e0 by task drm-crc-control/5136
[   68.720549][ T5136] 
[   68.720551][ T5136] CPU: 2 UID: 0 PID: 5136 Comm: drm-crc-control Tainted: G    B               7.4.0 #1 PREEMPT(full) 
[   68.720556][ T5136] Tainted: [B]=BAD_PAGE
[   68.720557][ T5136] Hardware name: QEMU Ubuntu 26.04 PC (i440FX + PIIX, 1996), BIOS 1.17.0-debian-1.17.0-1ubuntu1 04/01/2014
[   68.720559][ T5136] Call Trace:
[   68.720560][ T5136]  <TASK>
[   68.720561][ T5136]  dump_stack_lvl+0xe8/0x150
[   68.720566][ T5136]  print_address_description+0x55/0x1e0
[   68.720570][ T5136]  ? strcmp+0x8a/0xc0
[   68.720573][ T5136]  print_report+0x58/0x70
[   68.720576][ T5136]  kasan_report+0x117/0x150
[   68.720580][ T5136]  ? strcmp+0x8a/0xc0
[   68.720584][ T5136]  strcmp+0x8a/0xc0
[   68.720587][ T5136]  crc_control_show+0x298/0x390
[   68.720591][ T5136]  ? __pfx_crc_control_show+0x10/0x10
[   68.720596][ T5136]  ? __kvmalloc_node_noprof+0x324/0x820
[   68.720600][ T5136]  ? seq_read_iter+0x202/0xe10
[   68.720603][ T5136]  ? seq_read_iter+0x202/0xe10
[   68.720607][ T5136]  seq_read_iter+0x4ef/0xe10
[   68.720612][ T5136]  seq_read+0x367/0x480
[   68.720615][ T5136]  ? kasan_save_track+0x51/0x90
[   68.720619][ T5136]  ? __pfx_seq_read+0x10/0x10
[   68.720623][ T5136]  ? __debugfs_file_get+0x5e0/0x720
[   68.720627][ T5136]  ? __pfx___debugfs_file_get+0x10/0x10
[   68.720631][ T5136]  ? apparmor_file_permission+0x1fb/0x2b0
[   68.720636][ T5136]  full_proxy_read+0x127/0x1f0
[   68.720640][ T5136]  ? __pfx_full_proxy_read+0x10/0x10
[   68.720644][ T5136]  vfs_read+0x20c/0xa70
[   68.720647][ T5136]  ? __pfx___mutex_lock+0x10/0x10
[   68.720650][ T5136]  ? __pfx_vfs_read+0x10/0x10
[   68.720654][ T5136]  ? __fget_files+0x3a0/0x420
[   68.720658][ T5136]  ? __fget_files+0x2a/0x420
[   68.720663][ T5136]  ksys_read+0x150/0x270
[   68.720666][ T5136]  ? __pfx_ksys_read+0x10/0x10
[   68.720669][ T5136]  ? rcu_is_watching+0x16/0xb0
[   68.720674][ T5136]  do_syscall_64+0x171/0x540
[   68.720679][ T5136]  ? entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   68.720682][ T5136]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   68.720686][ T5136] RIP: 0033:0x450742
[   68.720688][ T5136] Code: 08 0f 85 e1 df ff ff 49 89 fb 48 89 f0 48 89 d7 48 89 ce 4c 89 c2 4d 89 ca 4c 8b 44 24 08 4c 8b 4c 24 10 4c 89 5c 24 08 0f 05 <c3> 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 00 f3 0f 1e fa 55 48 89 e5
[   68.720691][ T5136] RSP: 002b:00007f55aa6aaf58 EFLAGS: 00000246 ORIG_RAX: 0000000000000000
[   68.720694][ T5136] RAX: ffffffffffffffda RBX: 0000000000000003 RCX: 0000000000450742
[   68.720697][ T5136] RDX: 0000000000000200 RSI: 00007f55aa6aafb0 RDI: 0000000000000003
[   68.720699][ T5136] RBP: 00007f55aa6aaf80 R08: 0000000000000000 R09: 0000000000000000
[   68.720701][ T5136] R10: 0000000000000000 R11: 0000000000000246 R12: 00007f55aa6ab6c0
[   68.720703][ T5136] R13: 00007fff594a42c0 R14: 00007f55aa6abce4 R15: 00007fff594a43b7
[   68.720707][ T5136]  </TASK>
[   68.720708][ T5136] 
[   68.720709][ T5136] Allocated by task 5137:
[   68.720710][ T5136]  kasan_save_track+0x3f/0x90
[   68.720713][ T5136]  __kasan_kmalloc+0x93/0xb0
[   68.720717][ T5136]  __kmalloc_node_track_caller_noprof+0x4b3/0x720
[   68.720720][ T5136]  memdup_user_nul+0x2c/0x110
[   68.720724][ T5136]  crc_control_write+0x136/0x3f0
[   68.720728][ T5136]  full_proxy_write+0x127/0x1f0
[   68.720732][ T5136]  vfs_write+0x29a/0xb90
[   68.720734][ T5136]  ksys_write+0x150/0x270
[   68.720737][ T5136]  do_syscall_64+0x171/0x540
[   68.720741][ T5136]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   68.720744][ T5136] 
[   68.720745][ T5136] Freed by task 5137:
[   68.720746][ T5136]  kasan_save_track+0x3f/0x90
[   68.720750][ T5136]  kasan_save_free_info+0x46/0x50
[   68.720754][ T5136]  __kasan_slab_free+0x70/0x90
[   68.720757][ T5136]  kfree+0x1c7/0x650
[   68.720761][ T5136]  crc_control_write+0x2f0/0x3f0
[   68.720765][ T5136]  full_proxy_write+0x127/0x1f0
[   68.720769][ T5136]  vfs_write+0x29a/0xb90
[   68.720771][ T5136]  ksys_write+0x150/0x270
[   68.720774][ T5136]  do_syscall_64+0x171/0x540
[   68.720778][ T5136]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   68.720781][ T5136] 
[   68.720782][ T5136] The buggy address belongs to the object at ffff88802b43e6e0
[   68.720782][ T5136]  which belongs to the cache kmalloc-8 of size 8
[   68.720796][ T5136] The buggy address is located 0 bytes inside of
[   68.720796][ T5136]  freed 8-byte region [ffff88802b43e6e0, ffff88802b43e6e8)
Freed by task 4406:
 kfree+0x1cc/0x650
 crc_control_write+0x2f5/0x3f0
 full_proxy_write+0x12c/0x1f0
 vfs_write+0x29b/0xba0
 ksys_write+0x155/0x270

Could you please confirm this finding in the DRM CRC control file?

Thank you,
Rahul Priolkar

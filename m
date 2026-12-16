Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE804606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J6qeD8cV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1AF10112566;
	Wed, 16 Dec 2026 08:34:50 +0000 (UTC)
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com
 [209.85.219.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C22F410E235
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:28:28 +0000 (UTC)
Received: by mail-qv1-f43.google.com with SMTP id
 6a1803df08f44-921cf98f9e4so7360426d6.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 16:28:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797380908; cv=none;
 d=google.com; s=arc-20260327;
 b=nK5n4iVJrL3uL12MK+JSdlLs31oqMh0mUAQT7eVhU5IlC99/xfG9ASzC5xGsKtimfj
 55MJvVUyqpLRlnDi9wFhk0KF4IipmQ7IMEjwcdvNv4yPgcsU8avroqz2ILuyEJIW7kUi
 1UloD8kZounTDj2P/NQqcCd+JCianbT3hPHVi/7LTvJDw3NSMjOTMTF1jybcvbilxRuv
 Yp1eGubwcAWcn37zlM+FTSgSkD1Myw7rb26Qi39lZL2i8YKLo4gis4Gdux+VTbGvgfWA
 zQOgiBKGvQAGFWYHI0UjEDyNENC46edDusHjP8nQd/QQCYfLTv6OyqEprwctGxBPriPE
 WLeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :mime-version:dkim-signature;
 bh=caGMaZLRNxC2lFoAhuSU7MPm00YR/5/90KvWGykDqU0=;
 fh=RPfmNbL6XMMnkJvVOLUjrXgG8vqFrhVwK+iWTHJ6UE8=;
 b=QuI+eW/jvpmWC/PM1YTsrMLiBMELtbM9em6UMONOwdPZXGnw+pHuX/4KkCNNoY1mNG
 chE/hiAWf0XfmxKD+xS1Tvj7ZfQdymJGByCXFK6tFTXkpeY6EqOjAPZIJbGeAtgF7Vah
 sAHf1JlwCtEwJM5DK30eef4RP/YndvR3sK849CPh3a25QgtPAPqhU6r9f3pg78JcEUIC
 oUibE2FwoAGKeMGDz3l3sCOj+5YU4zJ+1ADTg+IJQl/uHJTB1CMuqcrSqTiKYiGOxmZy
 GBZg0PAB0Piib8Q7dcWxk9gYH6AfieEWTJIwSyAZakbSEYdVlMyiF0HITExraxQvk2Y3
 WuTQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797380908; x=1797985708; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=caGMaZLRNxC2lFoAhuSU7MPm00YR/5/90KvWGykDqU0=;
 b=J6qeD8cVaR5mPdpG2VVZ8qpPbuEnVKvxCzURicTF2xf0QM+1nvr9ES97QOhdrb3+0q
 SBSGJMz6uHqOkZ57lC+9zxQqAf/lv6fdIz6j61MSOPJJipijPTB9z7fKsL7Uze2gOoB+
 ckhb+ke1gViTavQR2Sktb/N2l4iVp/jIlEzL8aeLqpiz5d0+ijrNQShUBuVBq5GzZuUk
 ZEquzFo/Zhy/pKTTpZSJ6yfrcStQ2lxco1c6TWq7U8UBE5911QedHUyci5EVDlEIEj09
 s/6X6G/g+P7Zr7s0jysd3G0Wc9BjM2PUeN0Im4w6TOtKf9EIDQcsGPKrChTibg6u6xQ6
 PJBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797380908; x=1797985708;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=caGMaZLRNxC2lFoAhuSU7MPm00YR/5/90KvWGykDqU0=;
 b=cpV9uF75FLvw3Lz3NYgFNWhWLqZD1wGKHeHlTgkTjOl6g1wctxMrRjstHlj4RVd5yG
 VfFElHQuILYRxKj/WJQ2IaDK3nWZYRrJ8N0mdYAm4AUc8yKE5zJyqARGUmKo4WrqyR3K
 n6W5xtz1uhnW8mNLKU3dM/BaKaGmGBXbLB4BUlV6xvuEUjCptSZFzQWvnrSafJaN3ba7
 wCvHC1GYK3kJNmfLht1ntxkN3Qxh7ocoONJTks8I7pZaKGJnLmF3Y8tbSEDBYpxRY16+
 I2UHt/qHkKbp/akVBt0zj+5SKXNEtOjB41xh0JZPlu/gA2OMMWUV99Xuq9BsZrB8rWC2
 4sEA==
X-Forwarded-Encrypted: i=1;
 AL+hErGNojWHQpJnJHA292A/bGKDGyoiZDaup8OtvqCXirHQMgdrD8TVFSwwvLnJP2/t8i7ZLqtgOmUZA0I=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFHpbwDeJ1xcpwk75bdNK2XrKHkEeq1PlF5pJbTrVTxNjw9hSl7
 hOe8F7l7yKOYhUQ2R2F/yB0m1rP8NJIB1HxCmo6wMeZUYGMo4+WYMAphg5UcYWrJZkLPj1ERHWU
 Grw5vmk3b0wPKMBCpE0vogsNilrG/Qqo=
X-Gm-Gg: AZFdTZdayvUC0dhUJrJlJPJx3baRM+Sm94Q53IeCBL7mmcFifZt+9PoTfBX7B0v6ECE
 upUxfQF/TnnH+N5We1bLuZQtP1jrWWxCOxGBSALsg5PH02hD8b+l+RmrLz00qySRvzCrIjq8vb9
 x996j1XyvI3xgfn3Qri3wcqirPjveeJtfAGYlDicxzHS6ADtrt6662dvgp6rZ3N9LCtlepmemMH
 nPEs1O0/l/atdz3IGJZ0CCqiF1/KNd20qWjmtzJoWx5dcy7y8Kj3rv0KtFaY2Oq1FXo/2mMHdo+
 nLDL2SteUKOkYBq81V8cvjUwa3v3wBESzJtLpGI3/neht8VcgA7GBpLurc4cs+eOyDTdC8YqUeu
 NdgGlJ0awMFEH+X1zrzYdWEPCSRpG3vWPp5sUE9KviLz5ik8cZhfHwgPgwUJXT/kKwvefvoVr09
 ZWfikwQhzqLd5YEkY5Gz5V/bRC4/s/sSXBEmZOcjKcnwYIL9vT0AqNdzufqIn7DpQMnsgikP/ks
 KTB
X-Received: by 2002:a05:6214:5f05:b0:923:f2d9:bdc3 with SMTP id
 6a1803df08f44-924366c3194mr14760126d6.40.1797380907268; Tue, 15 Dec 2026
 16:28:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Pierre Fur <piero.fur@gmail.com>
Date: Tue, 15 Dec 2026 18:28:15 -0600
X-Gm-Features: Aa3M54q50p43R3ZD9Pj6EpusCVUo-lNaRtktu1qBQi1RXdnwe8JB6GCzZkqJjaE
Message-ID: <CAEKsbxKYQzZNjzYvpCptTtgz7=+hxA0sQJU5tU06=ivTCLTo+g@mail.gmail.com>
Subject: [BUG] misc: fastrpc: use-after-free of compute-cb struct device in
 dma_buf attachments and buffers across fastrpc_rpmsg_remove()
To: srini@kernel.org, ekansh.gupta@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, loic.minier@oss.qualcomm.com, 
 regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Srinivas, Ekansh, Lo=C3=AFc,

We hit a kernel Oops in dma_buf_debug_show() (followed by a permanent
system-wide dma_buf deadlock) on a Snapdragon X Plus (X1P-42-100) laptop
after restarting the CDSP remoteproc while FastRPC clients had active
sessions and dma_buf mappings.

Tracing drivers/misc/fastrpc.c shows two interacting issues:

1. STILL UNFIXED in mainline (torvalds/linux HEAD d2aa638ce218) and
   linux-next: fastrpc_rpmsg_remove() destroys all compute-cb platform
   devices via of_platform_depopulate(&rpdev->dev) (or
   fastrpc_cb_devices_destroy() -> of_platform_device_destroy() in
   linux-next) while surviving struct fastrpc_user instances, their
   dma_buf attachments (fl->maps), coherent allocations (fl->init_mem,
   fl->mmaps, ctx->buf), pending ctx->put_work workers, and exported
   dma_bufs (FASTRPC_IOCTL_ALLOC_DMA_BUFF) still hold unreferenced raw
   pointers to &pdev->dev (sess->dev).

   Note: This may also relate directly to the active v7.4-rc7 regression
   tracked against 5cb8f2410bee ("misc: fastrpc: drop the DSP-response
   reference on channel removal", Link:
   https://lore.kernel.org/r/axxy2eHhgMi4rvXo@tern/), because scheduling
   ctx->put_work in fastrpc_notify_users() right before
   of_platform_depopulate() makes fastrpc_user_free() / fastrpc_free_map()
   / fastrpc_buf_free() run against the freed/IOMMU-detached compute-cb
   struct device during SSR instead of leaking fl as v7.3.x did.

2. FIXED in mainline v7.4-rc7 (not yet in linux-7.3.y): On v7.3.8,
   in-flight invokes during SSR (fixed by 5cb8f2410bee) and
   signal-interrupted invokes returning -ERESTARTSYS (fixed by
   28b1f55cba43 + d2aa638ce218) leak ctx -> fl -> fl->maps permanently.
   In our session this pinned ~16-17 GiB of leaked dma_buf pages across
   NPU runs/restarts and kept the dangling dma_buf_attachment objects
   alive on dmabuf_list for 5+ hours after CDSP restart until reading
   /sys/kernel/debug/dma_buf/bufinfo triggered the Oops.

Environment
-----------
- Hardware: HP OmniBook 5 Laptop 14-he0xxx (board 8E33, BIOS F.07,
  Qualcomm Snapdragon X Plus X1P-42-100, Hexagon v73 CDSP)
- Kernel observed on: linux-omarchy 7.3.8-12-omarchy (upstream Linux
  7.3.8; drivers/misc/fastrpc.c is completely unpatched vs. v7.3.8;
  x1p42100-hp-omnibook-5.dts is currently out-of-tree)
- Code also verified unfixed on: torvalds/linux master (d2aa638ce218)
  and linux-next (as of 2026-12-15)

Observed Sequence & Kernel Oops
-------------------------------
1. Multiple CDSP FastRPC clients had mapped dma_bufs and blocked in
   fastrpc_internal_invoke() after memory pressure.
2. CDSP was restarted via sysfs:
     echo stop  > /sys/class/remoteproc/remoteproc1/state
     echo start > /sys/class/remoteproc/remoteproc1/state
     systemctl restart cdsprpcd
   This triggered fastrpc_rpmsg_remove() -> of_platform_depopulate(),
   destroying the old 32300000.remoteproc:glink-edge:fastrpc:compute-cb@*
   platform devices while leaked/open fastrpc_user objects still held
   dma_buf_attachments pointing at those struct device instances.
3. Later reading /sys/kernel/debug/dma_buf/bufinfo triggered a fatal
   Oops inside dma_buf_debug_show() while holding dmabuf_list_mutex and
   buf_obj->resv:

Unable to handle kernel paging request at virtual address c7d43db9a13b7ed6
Mem abort info:
  ESR =3D 0x0000000096000004
  EC =3D 0x25: DABT (current EL), IL =3D 32 bits
  SET =3D 0, FnV =3D 0
  EA =3D 0, S1PTW =3D 0
  FSC =3D 0x04: level 0 translation fault
Data abort info:
  ISV =3D 0, ISS =3D 0x00000004, ISS2 =3D 0x00000000
  CM =3D 0, WnR =3D 0, TnD =3D 0, TagAccess =3D 0
  GCS =3D 0, Overlay =3D 0, DirtyBit =3D 0
[c7d43db9a13b7ed6] address between user and kernel address ranges
Internal error: Oops: 0000000096000004 [#1]  SMP
CPU: 1 UID: 0 PID: 793696 Comm: python3 Tainted: G        W
7.3.8-12-omarchy #1 PREEMPT(full)
Tainted: [W]=3DWARN
Hardware name: HP HP OmniBook 5 Laptop 14-he0xxx/8E33, BIOS F.07 04/16/2026
pstate: 81400005 (Nzcv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=3D--)
pc : string+0x54/0x1e0
lr : vsnprintf+0x1e8/0x620
sp : ffff8000a63a3810
x29: ffff8000a63a3810 x28: 0000000000000004 x27: 0000000000000005
x26: 00000000ffffffd8 x25: ffff8000a63a3960 x24: ffffab01da7b102b
x23: ffff00004a7c0000 x22: 00000000ffffffff x21: ffff00004a7b072d
x20: ffffab01da7b102b x19: 0000000000000405 x18: ffff8000a3915078
x17: 0000000000000000 x16: 0000000000000000 x15: 0000000000000000
x14: 0000000000000000 x13: 0a3a736563697665 x12: 4420646568636174
x11: 0000000000000000 x10: 0000000000000009 x9 : ffffab01d93f2adc
x8 : 0000000000000009 x7 : 0000000000000000 x6 : 00000000ffffffff
x5 : 00000000ffffffff x4 : 0000000000000000 x3 : ffffffffffff0a00
x2 : c7d43db9a13b7ed6 x1 : ffff00004a7c0000 x0 : ffff00004a7b072d
Call trace:
 string+0x54/0x1e0 (P)
 vsnprintf+0x1e8/0x620
 seq_printf+0xec/0x120
 dma_buf_debug_show+0x1d4/0x320
 seq_read_iter+0x14c/0x520
 seq_read+0xf0/0x1b0
 full_proxy_read+0x70/0xd0
 vfs_read+0xd0/0x3c0
 ksys_read+0x70/0x130
 __arm64_sys_read+0x24/0x50
 invoke_syscall.constprop.0+0xb0/0x130
 el0_svc_common.constprop.0+0x114/0x140
 do_el0_svc+0x28/0x58
 el0_svc+0x48/0x310
 el0t_64_sync_handler+0xc0/0x110
 el0t_64_sync+0x1b8/0x1c0
Code: 91000400 eb0600bf 54000900 aa0503e4 (38646845)
---[ end trace 0000000000000000 ]---

Note that x12/x13 (4420646568636174 / 0a3a736563697665) decode in
little-endian ASCII to "tached Devices:\n", matching
drivers/dma-buf/dma-buf.c:1793-1799:

    seq_puts(s, "\tAttached Devices:\n");
    list_for_each_entry(attach_obj, &buf_obj->attachments, node) {
        seq_printf(s, "\t%s\n", dev_name(attach_obj->dev));
        attach_count++;
    }

Because the Oops terminated the reader while holding dmabuf_list_mutex
(and buf_obj->resv), every subsequent dma_buf_export() / dma_buf_release()
system-wide deadlocked, freezing the desktop session.

Root Cause in drivers/misc/fastrpc.c (mainline d2aa638ce218 & linux-next)
-------------------------------------------------------------------------
1. Raw unreferenced struct device * stored in session contexts:
   - fastrpc_cb_probe() (mainline:2487; fastrpc_cb_init() in
     linux-next:2494) stores raw `sess->dev =3D &pdev->dev` with no
     get_device().
   - fastrpc_device_open() (mainline:1893) assigns
     `fl->sctx =3D fastrpc_session_alloc(fl)` without taking a device
     reference.
   - fastrpc_map_attach() (mainline:977, linux-next:986) calls
     `dma_buf_attach(map->buf, sess->dev)`. dma_buf_dynamic_attach()
     (drivers/dma-buf/dma-buf.c:1049) stores raw `attach->dev =3D dev`
     without get_device() and links the attachment onto
     dmabuf->attachments.
   - __fastrpc_buf_alloc() (mainline:502) stores raw `buf->dev =3D dev`
     (i.e. fl->sctx->dev) for fl->init_mem, fl->mmaps, ctx->buf, and
     FASTRPC_IOCTL_ALLOC_DMA_BUFF exported dma_bufs
     (fastrpc_dmabuf_alloc(), mainline:1920).

2. Unconditional destruction of compute-cb platform devices in
   fastrpc_rpmsg_remove():
   - fastrpc_rpmsg_remove() (mainline:2859) calls
     of_platform_depopulate(&rpdev->dev) (and linux-next:3017 calls
     fastrpc_cb_devices_destroy() -> device_for_each_child_reverse(...,
     of_platform_device_destroy)).
   - fastrpc_cb_remove() (mainline:2514) / fastrpc_cb_devices_destroy()
     (linux-next:2510) only clear `cctx->session[i].valid =3D false`.
   - of_platform_device_destroy() calls platform_device_unregister(pdev),
     which both tears down the device's IOMMU/DMA state via device_del()
     and drops the final refcount on &pdev->dev, freeing struct
     platform_device / struct device and dev->kobj.name.
   - This happens immediately while:
     a) Userspace processes still hold open /dev/fastrpc-* fds with
        active fl->maps (dma_buf_attachments reachable via debugfs
        dmabuf_list), fl->mmaps, and fl->init_mem;
     b) ctx->put_work items just scheduled by fastrpc_notify_users()
        (mainline:2675, 2684) are still queued/running asynchronously
        and will subsequently call fastrpc_buf_free(ctx->buf),
        fastrpc_user_free() -> fastrpc_buf_free(fl->init_mem / fl->mmaps)
        (dma_free_coherent(buf->dev, ...)), and fastrpc_free_map()
        (dma_buf_unmap_attachment_unlocked(map->attach, ...));
     c) Exported dma_bufs from FASTRPC_IOCTL_ALLOC_DMA_BUFF are still
        held by userspace (later calling dma_get_sgtable(),
        dma_mmap_coherent(), and dma_free_coherent() on buf->dev).

3. Related lifetime issue in fastrpc_dmabuf_alloc() (mainline:1910-1949):
   - Exported dma_bufs store raw `buf->fl =3D fl` and `buf->dev =3D fl->sct=
x->dev`
     without calling fastrpc_user_get(fl) or taking a device reference.
   - If userspace closes /dev/fastrpc-* before closing the exported
     dma_buf fd (even without SSR), fastrpc_user_free() frees `fl`, and
     subsequent fastrpc_dma_buf_attach() (line 884), fastrpc_mmap()
     (line 934), or fastrpc_release() -> fastrpc_buf_free() (line 481)
     dereferences freed `buf->fl->cctx`.

Minimal Reproducer (no memory pressure required)
------------------------------------------------
1. Open /dev/fastrpc-cdsp (or /dev/fastrpc-adsp).
2. Allocate a dma_buf (e.g. from /dev/dma_heap/system) and attach/map it
   via FASTRPC_IOCTL_MEM_MAP (or keep an invoke in flight). Keep both
   fds open.
3. Trigger DSP stop / SSR:
     echo stop > /sys/class/remoteproc/remoteproc1/state
4. Either:
   a) Read /sys/kernel/debug/dma_buf/bufinfo -> UAF in
      dma_buf_debug_show() reading dev_name(attach_obj->dev) from the
      freed compute-cb platform_device (KASAN catches this immediately;
      without KASAN it faults once slab memory is reused/poisoned and
      leaves dmabuf_list_mutex permanently held); OR
   b) Close /dev/fastrpc-cdsp -> fastrpc_user_free() calls
      dma_buf_unmap_attachment_unlocked() / dma_buf_detach() and
      dma_free_coherent() on the already-unregistered/freed struct device.

Notes on Fix Direction
----------------------
Simply calling get_device(sess->dev) is not sufficient on its own: while
it prevents struct device / dev_name() memory from being freed under
dma_buf_debug_show(), platform_device_unregister() -> device_del() still
tears down the compute-cb device's IOMMU domain/ops, so later
dma_buf_unmap_attachment_unlocked() and dma_free_coherent() calls on a
del'd device would still run against a detached IOMMU.

Before fastrpc_rpmsg_remove() destroys the compute-cb child devices (or
alternatively, if compute-cb DMA/attachment teardown is synchronized with
channel removal):
- Prevent new ioctl attachments/allocations once rpdev removal begins
  (synchronized with active ioctl callers, not just a lockless rpdev
  check);
- Synchronize/drain any scheduled ctx->put_work items and detach/unmap
  remaining fl->maps (and tear down DSP-only coherent allocations such
  as fl->init_mem / fl->mmaps) while the compute-cb devices and their
  IOMMU domains are still registered; and
- Address exported FASTRPC_IOCTL_ALLOC_DMA_BUFF lifetime (refcounting fl
  and ensuring buf->dev cannot be unregistered/freed while an exported
  dma_buf is still alive).

Happy to test candidate patches on X1P-42-100 (HP OmniBook 5) with KASAN
enabled if helpful.

(Disclosure: Source-code tracing and this report were drafted with AI
assistance and verified against live hardware logs and upstream kernel
sources by the reporter.)

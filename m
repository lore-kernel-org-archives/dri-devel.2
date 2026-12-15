Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 490D4606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 06:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X1GmzK/W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E942710EBE7;
	Tue, 15 Dec 2026 06:14:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8CF9D10E884;
 Tue, 15 Dec 2026 06:14:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 38BC144FF6;
 Tue, 15 Dec 2026 06:14:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797315247;
 b=RI9IVoVoHQpNnP8dX1+zvk2dM3BzacYWb2JPxRb4GPU57/iC0FNttxeAAff0y7+dx5R7
 sxwZs8TCFiQRfFemlVpIyN24Pix7l2G281xKMSpdyYPMGB3A/GEPD3sePay/Wp3FKTiDH
 c+IhekaJob30xQ2h0cJn8sJkHuOvIg8d78zjzJ8MaCro6TsitqguGB5q0FdJ8WNSrsz95
 hmauOxslG5+QTJPEHnRPf2QTJuxGLEDbS2JmDk/He80bvnhKgqC+RoPLTF9Xu3KdSiOiv
 GpkvZqzh/2+qllR/BqMtfHAq7w65wmNVGPWkzz74dwmpqiKiRbrUGyhis7kidm8lIPA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797315247;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=S8V/5w+D8QfftJV5wQgtSttFwckiMz3pqpzvUVdaWW8=;
 b=Iz+6MbADCfXjI4/pA7I/7wCwdo4rEOZ81QO3W6+DA0JzGwjntQnqct4lhPxCc33xeoFt
 M+OIYyg+yee3B4a70BZEcP8AsUzI0J6UiZ08cDD4XhiCHA8No6/CY6MQgN+hDTbg97803
 meFiVa2lIqJuVVCvkAm0+OIIX7B3o1ufBLyySy3ZjxQXLtar64Zoz9wqmiRtc9GfVXwjR
 89BhCq+PWGcykQ4MD5T6LEbH+/pnsswASEvnUgztRtQ1KN/66oKq0+BfDvVCZI74A5a7S
 t+G+jwj56JQD/O7i938DjT5SMZS6Vbl2oup1no5noBQb0ZijGiHfKFfFBTMrdwoVcsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 7F8271F00936;
 Tue, 15 Dec 2026 06:14:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797315247;
 bh=S8V/5w+D8QfftJV5wQgtSttFwckiMz3pqpzvUVdaWW8=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=X1GmzK/W1ah3grkFOb/Zq/pRLQyeXm0qc680dbBROz+iYpUeWZdn+0qQq0Pjk9UwJ
 3oo0eOCqqeLQ2onjK7pcKtkMJsf8ZP+e53NZ529KA1eqL6C4Mk48aEnwA6ylVi9ptT
 dZxcs5ihfumNmk/4JNPG0+8OPiRi7iQxqJupKUHokfcFDIJBB1sBlAce0KjXC6TInH
 paX/pHmbPFi12Laozs2V8wqH8ORXGdGkTbAsai0/zK3XKLd4/tPsm82BeZ76kA0ohr
 h3laZvinN0WbD18g8zd+AO3n4jtqS/5HXL83QDw3zDjPN3khnBAxZTScmpySXxvmDS
 Ukwi4tbjLt1cA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D41FD53FCF;
 Tue, 15 Dec 2026 06:14:05 +0000 (UTC)
From: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>
Subject: [PATCH 0/4] drm/nouveau: avoid waking up on vulkan userspace probes.
Date: Tue, 15 Dec 2026 16:13:55 +1000
Message-Id: <20261215-nouveau-no-wake-v1-0-f498cc90a688@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MQQqAIBQFrxJ/nZBmLbpKtNB81SfQUKwgunvSa
 pjFzEMJkZFoqB6KODlx8EVkXdG8Gb9CsCtOqlG9VLITPuQTJheKy+wQWloLq+G6pqVSHREL3/9
 xnN73A3armN1hAAAA
X-Change-ID: 20261215-nouveau-no-wake-41bbeb4ed503
To: Lyude Paul <lyude.paul@maintainer.cc>, 
 Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 Dave Airlie <airlied@redhat.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1929; i=airlied@redhat.com;
 h=from:subject:message-id;
 bh=EUXhVfFm+RWB4C4TOkmEzKqsGATTF531FSvbhx1qS4Y=;
 b=owEBbQKS/ZANAwAKAQx081l5xIa+AcsmYgBrINqnBAfnE9aXjzuiLHp5RwaLduiXjRJ2HOVm2
 OU7ZcG0fumJAjMEAAEKAB0WIQQQptkdobBb0p9t66wMdPNZecSGvgUCayDapwAKCRAMdPNZecSG
 vo81D/0fBZRsvsGnl7Zl6vG+dRD2AusXDQlCw6yaEOdwomW4+A9VXNzA95tMPzujq/ZnhsSDgTB
 m/tF60fblSGgbN/rq6S6raQGcpG+qUqTSAnNCZRQXz0KYrSEBjvMiZ3KjFKdnSKrWbot1eC+Aaj
 6gZPZ3RIxxwxJjfRCvGGPCOrT/vdo4veqJ/9ZaVValn2pQ2xqtmNT23iHW+eIUFY/XcVdZQrpdK
 xEiPLkINR0jlX2P4aZV46HwE3mVDzueS1VmNEzb4iub9o0qajt2V/YuOScZxHkNQbUIj+sA9eSC
 15GXbCPsKt3HGI21u7Pz9r3UAxAS7zB5ynq1K8Mv4UAIIs+RLnAyWcmBOxEfV3B5TqAjMCrJj9p
 LJEp2mvTq5nMWjofpZQCTq+DNhUHCuH7pTAfIDYcfnXwUnmrJrkhoNeRWsSHKe6d9Q7pjYDTfPh
 BWQ7k1Ekq6is79m4GZLLI4D+f+6BwE0Qbh0oiz4mjT1db0CrBLU2jcPe9OUWoiWT7NgIeOUiHXT
 x2n6SPE4o8u48xF/FlAY9zpKXS22v4+EyrFEBV+zv4Uga4DuNWmp2lqpkeoOILvFommzA+tMxoY
 InGQFy8K9Whynn2fYVGzkinnORv5XcmpRSdlfwMdO40qs8rB2ph2ResyRevJInSV7RBF3gSATHs
 lap6A8rrkP+/JZQ==
X-Developer-Key: i=airlied@redhat.com; a=openpgp;
 fpr=10A6D91DA1B05BD29F6DEBAC0C74F35979C486BE
X-Endpoint-Received: by B4 Relay for airlied@redhat.com/default with
 auth_id=1321
X-Original-From: Dave Airlie <airlied@redhat.com>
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
Reply-To: airlied@redhat.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

At the moment when gtk starts an app even on the primary intel GPU
with a secondary NVIDIA, it has to wake the GPU up which can take
seconds.

The purpose of this series is to put in place lazy instantation of
some things and provide a new API to allow userspace vulkan probes
to occur without waking up the GPU.

This removes the device wake up from open and a number of ioctls,
and provides a new uAPI addition to probe for supported classes
without waking up the GPU.

The userspace to take advantage of this is:
https://gitlab.freedesktop.org/airlied/mesa/-/commits/nvk-no-wake

Dave.

---
Dave Airlie (4):
      drm/nouveau/fifo: add nvkm_fifo_engine_sclass_get()
      drm/nouveau/abi16: return engine classes from the device sclass query
      drm/nouveau: add a separate lock class for internal drm client.
      drm/nouveau: make open/ioctl not always wake card up.

 drivers/gpu/drm/nouveau/include/nvif/ioctl.h       |   3 +
 drivers/gpu/drm/nouveau/include/nvkm/engine/fifo.h |   4 +
 drivers/gpu/drm/nouveau/nouveau_abi16.c            | 124 +++++++++++++++------
 drivers/gpu/drm/nouveau/nouveau_abi16.h            |   2 +-
 drivers/gpu/drm/nouveau/nouveau_drm.c              | 117 ++++++++++++-------
 drivers/gpu/drm/nouveau/nouveau_drv.h              |  72 +++++++++---
 drivers/gpu/drm/nouveau/nouveau_exec.c             |   4 +-
 drivers/gpu/drm/nouveau/nouveau_gem.c              |   6 +-
 drivers/gpu/drm/nouveau/nouveau_sched.c            |   2 +-
 drivers/gpu/drm/nouveau/nouveau_uvmm.c             |  55 +++++----
 drivers/gpu/drm/nouveau/nouveau_uvmm.h             |  10 ++
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/base.c    |  86 ++++++++++++++
 12 files changed, 371 insertions(+), 114 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261215-nouveau-no-wake-41bbeb4ed503

Best regards,
-- 
Dave Airlie <airlied@redhat.com>



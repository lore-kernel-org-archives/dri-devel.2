Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4490A606A692
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNNYXoV1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CCFF510FC3B;
	Tue,  8 Dec 2026 15:44:24 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 96A4710E628
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 10:46:51 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bb666304fdso6527025e9.0
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 02:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796726810; x=1797331610; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=LAB6X2Xqc+K+rIWYu3QRXnQ4czN+zPV/dxpDRPAau1c=;
 b=SNNYXoV1hkiIidDEpQIQzsZLK+oDcojdQdC7/cI654uM3dQA1BW1Z9Xq2hWTmMbNgR
 1624J/XMFSTIp45K9g5FOCWgT1ywaUNOAbrbPg4xKpIntIsCp5Ix8LlmQ0auJTbGWzX0
 4mOrW03ptaQeeYtY4+YprPpJXUOQlaB7Po8AwYEL37gI0j8v3ip4ZcqfRPcbVyAMV+2K
 VR+l10CSsN6O/N6Vc1Ovc5/02Kx8sRRazXqaDkh2ArpZQ8YXpIt1gRmUSQQ4KExzDhsh
 oWAKk7WUsCQXmMcZn0LFTD0tUMDlJfFMclTpI739RBZ6r6k+powCXs+F3DpMI1KaC2uv
 8HPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796726810; x=1797331610;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LAB6X2Xqc+K+rIWYu3QRXnQ4czN+zPV/dxpDRPAau1c=;
 b=WgXJ1G1pnGrKlc3t28jrgWF4gSQQiD8vIdC5QEk3xmLoAZ6SpZaF/Ube80+89pkA2S
 T9Nv3sy94sNgV+yqU6rAjvtSYILPMUEDjJ2ZYNcV+2iXkpk8BTX0VrIHcigVsxwQJ2s/
 i8wgK/8NBsIrMwp/aVL7YFYX8cGI7kATTKDFrC1wR49KylsLmESb9nKXcXIV6xiyJxPx
 Jzxib1as4/AiZQ467X6KQ6iNYlBlwg1KF0kqOs5wDUlsSW+2L2w9cxOqJpBQHdxtyZlh
 Oh/MJancEzpvp6YzgWHEHoECrIeuSkdQzxkmQgilW9/MUWLdPU/dzDJWxtekbsiPdHnk
 3b3g==
X-Forwarded-Encrypted: i=1;
 AL+hErGDlJ1MEy5oOfT2zBA81MrTMWd/G0RVSvRy0bU4JWo7cWMRKhFPZlYDwjGIo/SW/2iX7EMMKqnOneI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/N/r6HYMAMVWjzXpKPeowgwCUy1fYbNaHs2pnaJgffhYrRBFwM
 YazEzAsRoXJl2VN4RGcPsFJwcM7lB3koNuYxOJeD1mRgoQuYk4Wcv7uY
X-Gm-Gg: AZFdTZc9zfRC4rpCzDDDzlv3PitLT6Eea5gwc5NfO0sg7bA+8X6lOZNe87uhtGf5O6x
 Qu3MB4p9kbVdn1H9aOoasTUSM++UCPiEgUn3guOjtB5bp7R0WvbXhb/V9xaBfFYkbE1SrtTXZUU
 uQT1DAtN9dQDO3tZPH/g60SUvD/G8OtvArnmMcvb+1K8AVoJ/2+IEwrk5RQY3YzXrYXGgYKUYd1
 7u0I5Q1c61PV/2J5iwPzds6qaA3+PxaBJmp14O09i76Ncu5d9YOiTNLPb3h+tY2V3gw8vGPonoj
 vNDB7WzYXmdnDkVSd0/NmSJCYcGjVCZtx3dLQJG9Gmym6qQntL0qheqZKJUHYgJDtC1H8ipTGZM
 rgMt8ZVo0iPYuiuY3WqqWn+QsmMN/H3NK2mFYxTYMgubBw9peOeuiFgFmRcXfkxmDDr0qrWcLbc
 NHDnnrY75qpiFtx7niyJbr4Gy+2cMbdvA5Ay4o+0Fb/vXy2B5qGEB5tkvGVd+Pl6/7WIpzIQO+6
 H8lLwWPdBM4PBmapORWJlZH1XisjFe2ZTQaPQWzXO7ie7fMv/SXcxjn5Nf1PnwrmhimaZXojpYG
 hi9QKGoQcrW5QXjIk0DEQmQYRQ==
X-Received: by 2002:a05:600c:4688:b0:49e:65f2:db64 with SMTP id
 5b1f17b1804b1-4bc06bae1cdmr46091305e9.5.1796726809844; 
 Tue, 08 Dec 2026 02:46:49 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc07c55014sm44269725e9.2.2026.12.08.02.46.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 02:46:49 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Zhi Wang <zhiw@nvidia.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Andrey Misiurov <andrey.misyrov@gmail.com>
Subject: [PATCH] drm/nouveau: fix a memory leak in r535_gsp_rpc_push()
Date: Tue,  8 Dec 2026 11:46:37 +0100
Message-ID: <20261208104637.792243-1-andrey.misyrov@gmail.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 9802f0a63b64 ("drm/nouveau: fix a use-after-free in
r535_gsp_rpc_push()") every fragment of a large RPC is sent as a copy,
and the caller's message is freed only if the reply is not an error.

The message is leaked if a fragment cannot be allocated or sent, or if
the reply is an error. No caller frees it: r535_gsp_cmdq_push() frees
the message it is given on both success and error, so callers treat a
pushed RPC as consumed.

kmemleak reports it when the first fragment cannot be allocated:

  unreferenced object 0xffff888141940000 (size 163840):
    comm "insmod", pid 4806, jiffies 4294989688
    backtrace (crc f2232866):
      kmemleak_alloc+0x61/0xd0
      ___kmalloc_large_node+0xc0/0x130
      __kmalloc_large_node_noprof+0x25/0x90
      ...
      __kvmalloc_node_noprof+0x54/0x210
      r535_gsp_rpc_get+0x4b/0x260 [nouveau]
      0xffffffffa78de195
      do_one_initcall+0x116/0x6b0
      do_init_module+0x266/0x810

Free the caller's message on every exit of the large RPC path.

Fixes: 9802f0a63b64 ("drm/nouveau: fix a use-after-free in r535_gsp_rpc_push()")
Cc: stable@vger.kernel.org
Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>
---
Found while reviewing a 6.12.y backport of 9802f0a63b64.

I do not have an NVIDIA GPU with GSP, so I tested it with a small test
module that calls r535_gsp_rpc_push() of the loaded nouveau on a fake
GSP in memory (the unnamed frame above is its init function). Tested
on a 6.12.88 debug kernel with KASAN and kmemleak. Without this patch
the message leaks in all five error cases; with it, the message is
freed once in every case and KASAN reports nothing.

 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/rpc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/rpc.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/rpc.c
index 3ca3de8..733e382 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/rpc.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/rpc.c
@@ -685,13 +685,13 @@ r535_gsp_rpc_push(struct nvkm_gsp *gsp, void *payload,
 		/* Wait for reply. */
 		repv = r535_gsp_rpc_handle_reply(gsp, fn, policy, payload_size +
 						 sizeof(*rpc));
-		if (!IS_ERR(repv))
-			kvfree(msg);
 	} else {
 		repv = r535_gsp_rpc_send(gsp, payload, policy, gsp_rpc_len);
 	}
 
 done:
+	if (payload_size > max_payload_size)
+		kvfree(msg);
 	mutex_unlock(&gsp->cmdq.mutex);
 	return repv;
 }
-- 
2.43.7


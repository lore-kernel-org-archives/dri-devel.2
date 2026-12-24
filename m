Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63CC9606A680
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 01:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gHyjXFqk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D24A010EB74;
	Thu, 24 Dec 2026 01:35:48 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6FD8710F298
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 01:35:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798076142;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=t8vNAdCF0PXc0pJ9I80cwAav9wWMRbH0fLAa6UyjGF0=;
 b=gHyjXFqk+tFDsefiZXloP5yRkOkYfTXQvb16cWI8Iw0oH5wYj2qi+sQVcU1zVR8VScz7qR
 czrD/8hSrRyvxt9cXCtt/S2Wb1VnrGHskbNhNbYs0zroKQDyRLs61UKcLFeT6bcda69KQD
 5WS1VLjnmRM2WRn2HxrXNBjHSamcbcU=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-385-2kywiMsZMVG7qHpKgObWlw-1; Thu, 24 Dec 2026 01:35:40 +0000
X-MC-Unique: 2kywiMsZMVG7qHpKgObWlw-1
X-Mimecast-MFC-AGG-ID: 2kywiMsZMVG7qHpKgObWlw_1798076139
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-4efcbe208b4so1210983f8f.0
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 17:35:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798076139; x=1798680939;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=t8vNAdCF0PXc0pJ9I80cwAav9wWMRbH0fLAa6UyjGF0=;
 b=J/CAKR6JmoD2amwy1AOObTIREoYer19kvzNPlBBHSy/HkUoaVI0sl1pOwsh4AFWHJE
 VLUdnnW8sQhaT7CaqFRwLMR4EvLR59TswL1c3d76ZVReSyvdKD1/iuaJMit5aOEWahCs
 oN3IsvIzBtxxsghGyPYunotkjS1MiXvxg5QacEnjv8mDNjCb+EDeZMP9r1RY7lFTLnPZ
 4f4YZzTtlHga+V4NVCN/OaLz6F4aA33mSWOkkDRZDhYck5sRhWATLS83NJHgkye0SQ7r
 YgFrf6AWdOb5AG518xzakvGaRCcl/b56kNq1saSiO6Xd+GzBprqsyhjiTSUWWxibrnws
 XBEw==
X-Gm-Message-State: AB4q+uF5GEMIQfKCyNcUHSRJQSmS0oC23yuYfieybIpD8wse208fR1ol
 h0k7Gxe3sU4MOyTfPNgAQ7H7bIDNFmOQqDN+xqCzpKQ/30dtscAu9R3zheqTahTbcDItFXqqrda
 /52+9HDSMG8tS/sWB2Ps3Y5OIRTD0LDKcQ8QB0Ift792S9hA7O7dsJm4Rwq6lIzVAK+0jNfXZxv
 om7oz1zc4TMLH3rJd6dAzV7JvyDwOHoDhRnvUa0IHyISpOluAUm6yNXbI=
X-Gm-Gg: AZFdTZcJwPsRfwZzesD6WPyGUzkGeRGeHo1EaJ+2H70I7TP/uOlbkqgcATD0rgl1dGP
 EmFYgToh0ZbTSB2Xns8pxPj2/C1vUABntsZCsF3+cTuIQ0uvyspTtGE/gnftklTWIQx6f0jy875
 UyRyabqIDfgR+EEBHhVhYraZMDullcnrljRka/tZQSX7WjJudkEcpxGcCHY17DATqnWj9FCo5Z9
 lvbos+tFGjwcSiOztP3o7bnf+aYzz0rU4vohhsUgbJKPGRlMgDjTQ5F1JFepeoh2lYIl9MPopU7
 +6kp2lWRctm3dW1pIas3NXjkfPFWkp8xmPdZbWm/5zdHBydFEjjJXUGuN701mKkPlMoUFgB5fdS
 MNxO3/Kgm2+PJ20LReyQb7U4cHktjhuQd6TGAxSYpKl78hyzI1UMZkCS534/Fs+l2PhQkjIQj+i
 M9k18M33arBZ+ZzojCJxVWAqLYqX2f6Y1OGmFQ/Ok62txXht8jfIvP4u7yzAoasnCOiOLu1EM4p
 Jmb
X-Received: by 2002:a05:600c:3b89:b0:4bd:cc48:250c with SMTP id
 5b1f17b1804b1-4bdcf8a25f9mr120719045e9.15.1798076139236; 
 Wed, 23 Dec 2026 17:35:39 -0800 (PST)
X-Received: by 2002:a05:600c:3b89:b0:4bd:cc48:250c with SMTP id
 5b1f17b1804b1-4bdcf8a25f9mr120718825e9.15.1798076138770; 
 Wed, 23 Dec 2026 17:35:38 -0800 (PST)
Received: from dbassey-thinkpadp16vgen1.tpbc.csb
 ([2a02:830a:b201:7a00:f3a2:3756:f33a:f586])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda363559csm277797315e9.0.2026.12.23.17.35.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 17:35:38 -0800 (PST)
From: Dorinda Bassey <dbassey@redhat.com>
To: dri-devel@lists.freedesktop.org
Cc: virtualization@lists.linux.dev, airlied@redhat.com, kraxel@redhat.com,
 dmitry.osipenko@collabora.com, gurchetansingh@chromium.org, slp@redhat.com,
 mripard@kernel.org, echanude@redhat.com, aesteve@redhat.com,
 Dorinda Bassey <dbassey@redhat.com>
Subject: [PATCH v3 1/3] drm/virtio: Fix silent error in vram_map_deferred()
Date: Thu, 24 Dec 2026 02:31:52 +0100
Message-ID: <20261224013529.3536069-1-dbassey@redhat.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: rJQeZ3UIwo7d-qHjX6aTSrwkvgLgUvcDcf52X6odPGQ_1798076139
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

virtio_gpu_vram_map_deferred() discards the return value
from virtio_gpu_vram_map(). If the map fails (e.g. blob
larger than host_visible_region), map_state stays at
STATE_INITIALIZING and the subsequent wait_event() in
virtio_gpu_vram_mmap() hangs forever in uninterruptible
sleep.

Set map_state to STATE_ERR on failure so callers detect
the error immediately.

Signed-off-by: Dorinda Bassey <dbassey@redhat.com>
---
 drivers/gpu/drm/virtio/virtgpu_vram.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_vram.c b/drivers/gpu/drm/virtio/virtgpu_vram.c
index 01241ce4d07c..20bba087e8f5 100644
--- a/drivers/gpu/drm/virtio/virtgpu_vram.c
+++ b/drivers/gpu/drm/virtio/virtgpu_vram.c
@@ -245,11 +245,16 @@ int virtio_gpu_vram_create(struct virtio_gpu_device *vgdev,
 
 void virtio_gpu_vram_map_deferred(struct virtio_gpu_object_vram *vram)
 {
+	int ret;
+
 	if (!(vram->base.blob_flags & VIRTGPU_BLOB_FLAG_USE_MAPPABLE))
 		return;
 
 	mutex_lock(&map_lock);
-	if (!drm_mm_node_allocated(&vram->vram_node))
-		virtio_gpu_vram_map(&vram->base);
+	if (!drm_mm_node_allocated(&vram->vram_node)) {
+		ret = virtio_gpu_vram_map(&vram->base);
+		if (ret)
+			vram->map_state = STATE_ERR;
+	}
 	mutex_unlock(&map_lock);
 }
-- 
2.55.0


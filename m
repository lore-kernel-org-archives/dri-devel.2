Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4093606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:53:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rboVOKPl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 30DE910E916;
	Thu, 10 Dec 2026 16:52:55 +0000 (UTC)
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com
 [74.125.82.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E9A8D10E916
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 16:52:48 +0000 (UTC)
Received: by mail-dy1-f174.google.com with SMTP id
 5a478bee46e88-38190551625so3685179eec.1
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 08:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796921568; x=1797526368; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=kzoeU5BiGAYWfKv4ijwFLaWj88SF8QmtsAqu22PnyyI=;
 b=rboVOKPlDsfLaVASUZL+IkhorLrTh8sL9CDNQZuKHN46eYaYVr9Pkd3+XMLqFzpyBC
 EnuqjJ3ONNO6lKrf9lpdksjRb0FdX+HFSApHAzmGxHenCeFdJ6DSeHlvU5vIfTnljJCK
 VBk5AJ8G+7RQsJagH6vXqqBKzr4khfQ6/vxeKFB8oCnixPNS3wN3WGHjnYuWPLs497yx
 5F+nL9IEityZktqZSdNevXvrJ1vmHh1Eum34d+YgOBB95vDN9KWG/E6TzbXQ5n8pEBOg
 aN4bNQFse077Z0n0jWUMYbjUk7MpBosV3/tLPb92mhR3PFFvpNdR8NkKzxzMr0cjxgea
 bVzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796921568; x=1797526368;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kzoeU5BiGAYWfKv4ijwFLaWj88SF8QmtsAqu22PnyyI=;
 b=2G/G5z9YqCwaUFtr+33jsT4SsOGlvyi7U8DHxaQBhRDZJZcZ3w0hClp4hIiFF5I07H
 ObaTYznpGnuCM8q6gNq6b+lSF6iCxjHg12yCzAFUjFLIkaE8kiTPyONOjIu2b7q9rGAS
 iDzGHH4fd9ddJufvH7Umdy/FEfL91gFdfepNgJI5H12fkDexJyA5/tAtrEgSrdJxG5Gm
 GczCbsRdkIiGU86WmnjX8Y70OzcXCvEKpR/esSCgEl+iLjclKKXVBGR11Iaz7/HErkJJ
 tpp4+1ZSIDBkvBw5OGVSlVHqhWoKk0CGWXMpzl0vIOZ7VX7THTmxVzzYeTkEQJZZoDAs
 d7og==
X-Forwarded-Encrypted: i=1;
 AL+hErHmOymJFHPmxp8fBKongF+A+v7jpeAkO+tOZW42w8+nODTkXk0ZJIURn1v/MqalJFX8zkh2CPCoPX4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGomyjMEXjZ6UoRvObEEF0F9lo3FoCqk18HAdpd01GpcVYVVCMO
 1smPDMf8+By1MlLBlKAC6uLqF+fMezonmvbP2XzPm+6tuM/ew4QaGRfjiG3npjtSMy4=
X-Gm-Gg: AZFdTZcX1vIaPcW/9kqmdZcRH6Kf0/toorr8SyXdIRAcrI3SLzmcUhbMsIYt49LQqRu
 POpABaG8ovgnIcdxo369zJQY2w6Hp1mfkIPp+tB+m1bc0jI7bbqUOZub9b8j5NvSl8HSVzXQ0Yz
 x4EZj+FCzkmMGKvNSduooTD6RXwSjU/QySTN2WDlHx86QAusdQlStvhEiBp+2I+VEGtANXkuY6Q
 CBCC3T5b9+SV2PRi3J+/hrHY6Kxjmx8Kt86Qz9gSayqgpsp6sQ9bdpStvQmYHACnh0fl9tn1elT
 EsVWbfnKbvcQCpZwtz0vGkFXRQT3sI1MNaxRqMc+rYpTDnbqKppJ3c33UezQv06iYJ+e8c0FYG3
 u2Odh1k/dlTLbG5wH0pUl/1y9uixViDknFofyA1hh0MhFhZxr5Cj+DHCOOUbd8wavpUIaNgwlaJ
 Oj0XO4UyF9wTNd/ksxYQvvxQZBZMgs+R6u3u3ITRGk6etohoKvcFqe3RWM4DSvo6hV+GbFZqPp3
 fI+OslZ8GO25LJ+zIIPKc4p+/SfYuXiU8NrbZitktR99RIup9zh+i1NMikUmNC25nLJHu5gKRdC
 FEEicda9p8AbVrfIoMGlfSXvdl7HncRuTYye01mAy4Dkh1eLXnkQ
X-Received: by 2002:a05:7300:c8c7:b0:36f:551:2bd5 with SMTP id
 5a478bee46e88-389bc5da249mr5211318eec.32.1796921567848; 
 Thu, 10 Dec 2026 08:52:47 -0800 (PST)
Received: from nagraj.tail8a2ac.ts.net
 ([2401:4900:894c:e10f:3b44:3f7a:4fad:eddf])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b614b11af1sm627888c88.1.2026.12.10.08.52.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 08:52:47 -0800 (PST)
From: Sumit Semwal <sumit.semwal@linaro.org>
To: christian.koenig@amd.com
Cc: phasta@kernel.org, akpm@linux-foundation.org, kuba@kernel.org,
 sumits@kernel.org, linux-media@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Sumit Semwal <sumit.semwal@linaro.org>
Subject: [PATCH 2/2] MAINTAINERS: Update Sumit Semwal's email address and
 cleanup
Date: Thu, 10 Dec 2026 22:22:27 +0530
Message-ID: <20261210165228.111290-3-sumit.semwal@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210165228.111290-1-sumit.semwal@linaro.org>
References: <20261210165228.111290-1-sumit.semwal@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I'm moving into a new role outside Linaro, so update the email
address to sumits@kernel.org

While at it, remove myself from panel drivers where I don't
contribute anymore.

Signed-off-by: Sumit Semwal <sumit.semwal@linaro.org>
---
 MAINTAINERS | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..d8bc03dcbb67 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7865,7 +7865,7 @@ T:	git git://git.kernel.org/pub/scm/linux/kernel/git/teigland/linux-dlm.git
 F:	fs/dlm/
 
 DMA BUFFER SHARING FRAMEWORK
-M:	Sumit Semwal <sumit.semwal@linaro.org>
+M:	Sumit Semwal <sumits@kernel.org>
 M:	Christian König <christian.koenig@amd.com>
 M:	Philipp Stanner <phasta@kernel.org>
 L:	linux-media@vger.kernel.org
@@ -7938,7 +7938,7 @@ F:	rust/kernel/scatterlist.rs
 F:	samples/rust/rust_dma.rs
 
 DMA-BUF HEAPS FRAMEWORK
-M:	Sumit Semwal <sumit.semwal@linaro.org>
+M:	Sumit Semwal <sumits@kernel.org>
 R:	Benjamin Gaignard <benjamin.gaignard@collabora.com>
 R:	Brian Starkey <Brian.Starkey@arm.com>
 R:	John Stultz <jstultz@google.com>
@@ -8409,7 +8409,6 @@ F:	Documentation/devicetree/bindings/display/panel/jadard,jd9365da-h3.yaml
 F:	drivers/gpu/drm/panel/panel-jadard-jd9365da-h3.c
 
 DRM DRIVER FOR LG SW43408 PANELS
-M:	Sumit Semwal <sumit.semwal@linaro.org>
 M:	Casey Connolly <casey.connolly@linaro.org>
 S:	Maintained
 T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
@@ -8542,8 +8541,7 @@ F:	Documentation/devicetree/bindings/display/panel/novatek,nt36532.yaml
 F:	drivers/gpu/drm/panel/panel-novatek-nt36532.c
 
 DRM DRIVER FOR NOVATEK NT36672A PANELS
-M:	Sumit Semwal <sumit.semwal@linaro.org>
-S:	Maintained
+S:	Orphan
 T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
 F:	Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
 F:	drivers/gpu/drm/panel/panel-novatek-nt36672a.c
-- 
2.53.0


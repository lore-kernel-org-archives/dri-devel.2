Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25853606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4pWpQIK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 96EB010E132;
	Tue, 15 Dec 2026 23:11:33 +0000 (UTC)
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com
 [209.85.208.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3564810E2F1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 23:11:27 +0000 (UTC)
Received: by mail-lj1-f176.google.com with SMTP id
 38308e7fff4ca-3ae854fd0f5so14716541fa.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:11:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797376285; x=1797981085; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RJQ5dXUR9QQ0gbirq3S1OsXybNgiXG+RKVLDT1L29IA=;
 b=F4pWpQIKc5ODsVhHpRohohPj11xWp9piUH6RWs3ciKjJFkDReKM3mOhklNM1Gx12wU
 izMOyQ2JTObx6IKwUGeGQx7FJ/lL6AEF7i5QDOE4i2xUDbLAJdlxKSr8p/8dYZFzdKXp
 FCKy5rXlSNS/oMVOEcUlsH5poy7TaxAGfmaW5OFO3lCkHpjQRJdoZpjtL1q6pCnDYp7+
 yQVUd4kZVjn+spIgQOgWb/rI+u9bnOhbWsQjs9+G0N5P4HqSJ3OA91Ln4wxA+Wu6OH9A
 torYoNNek4VrhKSPRDBOhKvNv6Z+CeK1GF869Jt7vmZB3qKclcanGbXjDzArdjK/jmcC
 zeeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797376285; x=1797981085;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RJQ5dXUR9QQ0gbirq3S1OsXybNgiXG+RKVLDT1L29IA=;
 b=sMMVnjTTDYQjRmG8qqWmsROqmF0QkU3pf9DSQcikXWr5clV4NTQakQRE+FvTwzDSP+
 bHntai18tJcYy8fk6A6W51oCwwpao7Is/704L8lxd1mo7ANlZDYYKTnt29sualZAAQzH
 M+fyXkv0GvUUxiXpy9T1XSv67bQqeXPjhqKnQE0XoTgge0jKyhZDpk687NKbdRdNBmMP
 07o2NsF4VHjhAJQhypXjiirTTmcn6V3TD5/rN2AQipKdEqXfM7bfqsWdInwuVuo045NE
 W5bjVSoe3OM5GTMs1eLnuqobWIQfMJQWRqZ7R/4doZY7Ww+SBu5rToRHNb/KzcrzVbox
 HECw==
X-Forwarded-Encrypted: i=1;
 AL+hErHajUAGp8y25JBaHISoHMmu1fhCB3eAo9TUodb0+/qgW4QLwA61qCNYV/cX0IUVlYymdZ/MumZMBv8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHDEMYlhkTFtflhEQazTH1gw/gXsw64mZC16XOrvBX8S0Nb19LI
 kq3f8bXtLIKPK/F/FdSHynd0T7+kG/GZebU0icT8u+/c/FR8n8fEvXkW
X-Gm-Gg: AZFdTZdxvSjItFyf29VcpTEAHeUDAGajAH4q1Ol6Ej4a8CD5YLjUjjK5TZnHeByhHgl
 mlJnarArRGuMo/dxE7TFw3mvfYPbY6g+kRTiyn5vMiK/oZqSf9C41JyYXSQGnC4GOKH45LsIbYK
 znfZVYzuUmzgc2DKW3wZYpX+4mQrE6TNpV3O7Q6yoxbPxaAbDun/DUUPHn7tdNJVC5CL6G2esmJ
 OajyUWFtktPjvPAw74H95F6ydFngTolYA+sC558oW9a/PxBXR63ib/YdMufGZLUjo5E9oHIGuFb
 +Ow8jFOS1enxV0A7pJIxlEN84c6OinG7vM/ovKSOG5r+kdQL/4+bs8S1ebGJkgp+ctxQygngSBP
 WYgHrwaNRiWCyOLeH103LaZdGkebqrQnojVD6lrs0OspsOlUElO8jsX4gHmfRNvNcszM7TOTTIi
 4DuFqoszj7/ealD6vhfV8oC78/iGswHPdn66ds6xfuYW8sOZfFj5r+6BDnshnYnHp1szmasxED9
 kAVSrFigPEBwdAgRWdhdAmjWEjgD760hdmFm3UMBWs52mZcQ4rvaO/f+k7K7uCNzCsIJivxe2k0
 1HPjqaVZgaYkWr+kx/LHq7a/Ndtxy3uSvCxJAgD0sJcOrQTSlqVizTAEHMWs+hFku6TOvNGJGsK
 DYsyV953rsSxlBdFcM/1G9thTU6U/4sepe4XYAOBIxLZho25kMBu7pGE2FLmm1+O+fmOPomlrx3
 cO3T+7ml5q3IP+QFLDFu3dytGFiMNXW+2oOFtGTS7q5Ai0ZBMI7a4M
X-Received: by 2002:a05:651c:3612:b0:3ae:25db:8a10 with SMTP id
 38308e7fff4ca-3b9c96ff4c2mr2602901fa.18.1797376285112; 
 Tue, 15 Dec 2026 15:11:25 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b9dee80fc3sm1746431fa.30.2026.12.15.15.11.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 15:11:24 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Alexey Minnekhanov <alexeymin@minlexx.ru>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: David Heidelberg <david@ixit.cz>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, phone-devel@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: display: novatek,
 nt36672a: Add Tianma TL062FVMC32-01
Date: Wed, 16 Dec 2026 01:10:17 +0200
Message-ID: <20261215231018.168707-2-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215231018.168707-1-gabin278@gmail.com>
References: <20261215231018.168707-1-gabin278@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the Tianma TL062FVMC32-01 panel, used in the Lenovo S5 Pro
(lenovo-sprout).

Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
 .../devicetree/bindings/display/panel/novatek,nt36672a.yaml      | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml b/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
index a2222eb6add0..05fc1e350206 100644
--- a/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
+++ b/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
@@ -23,6 +23,7 @@ properties:
           - shenchao,fhdplus-video
           - tianma,fhd-video
           - tianma,tl060fvxs16-00
+          - tianma,tl062fvmc32-01
           - tianma,tl063fvmc43-02
           - tianma,tl063fvmca01-00
           - txdkj,txdi600yanpa-43v3
-- 
2.53.0


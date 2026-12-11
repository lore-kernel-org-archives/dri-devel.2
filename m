Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF46A606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oD+pAa7l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0637710E3FA;
	Fri, 11 Dec 2026 23:29:21 +0000 (UTC)
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3425410E179
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 23:28:40 +0000 (UTC)
Received: by mail-dl1-f46.google.com with SMTP id
 a92af1059eb24-1b5d5f5a5adso2945116c88.1
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 15:28:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797031719; x=1797636519; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=3Gn01CbgtjAS9OUFFAhdGMrjIgYbIxDm0lwrC+KiNwo=;
 b=oD+pAa7lErqXxLzqKoz4rti8ue9vAq3qAyJu5F2lkItdP5rhlDHq7J+GfRnIJunk04
 S2bngaAQEJvMBlOTTn0Am66ScizoFQMx2zi0K4L3gjAdi7p1cHne82kMmpEjavus6thH
 oc2PFlSR8Q4R01vpFiaFHNbMT0FfJdrnmlVfla8W04vym9FV1s50YoYiCq6OgtB1CVdP
 ay54WQNE6cbSK1J+eQ7Ls4XdOewmwbNZFC8vZV8RlTfiUyHEw8MUuWIuN4KKd0NUzfQ4
 oJHwQQdSK93fBWbuiZqJYeNI63Rkp4oKwgnE4Ya7oKkN7CdvCAESOHlI3zxeHCyL+TgH
 kJsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797031719; x=1797636519;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3Gn01CbgtjAS9OUFFAhdGMrjIgYbIxDm0lwrC+KiNwo=;
 b=2nE0bjGyhA358xUvQkTKuC29pBwiNMW7ikJb6jjDOIaMfRm9gwVqKpdKQi6qa2J3Jk
 hrCQXOef5K84WHAiEkhKkMoHxWxFTcPioUREGZRw5JvPmgQcrU4fAI+4A1KtT9JlJpGh
 WqrXrko2tofeBx21TbFzPYLnY+RL6hwCqe/3ZYvQU/w5SXLBmZOePkYe7SxBUxCRMoAP
 BKIAGQpInPxliNupZp3N0H1k6wubpBmmuUObRhqQMV2LLofEqKU8ASft4PxsOn7JLQih
 6Kasg+ea/xD6OgcMVYaU+dIhdxF98uflXeV6zMWAFwM+agAK3grs8bz2SPOQxnVyZPa2
 fl9A==
X-Forwarded-Encrypted: i=1;
 AL+hErG0rCJzqMoyhTrEvIqFauX2csUbAaiGyJvY9wfffiqJD3KPcVLLQlsMmvDZJ2SYI7/L66zgk3diir4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH4c77UL2IQvpzEDK7AnZoA/Ko3+vdrWTmu/6p+BGKv1TyUi61/
 KZC7QfkzxyHfUkDRwHKCg+Y8FpffFbOee9ANPcd96ywG9BYINCl/Vc88
X-Gm-Gg: AZFdTZeWgCJ3oy1aSeFZwq5A3MBP6c87MPcPOQ5YheNW+BmRjB4MIUlRRYnvdkQ9ibr
 GiK7f0V2EOrFdbWszfFrgrMgPSvXG9WhN7saRfvruqs/66/uxVu6gSX2X0nmt/6rPtmfOcnU0Mj
 YDX5Vp6rcGGL59CiXuUrqqff97imiTs8I1lN+AhnyYAr0HHr6+bvWw5WjFJZ1NDkk85L/ZsnI2B
 can4iKWizrr+SCyFhu0NI/lxVi+A5EJTtJNFFSnI5aj7DCdfYpJGDqtTiWMzlr95gvNq6VFJWwz
 Avb9XACWsf0p4M1rIiBeCdGNtN8SJttnoFhKphgcR0Xfg5j5xPpFIZI0nRPLQXWw6EMb+LJJKjd
 WG0nBhOmL6eWux1G/eAHqL6E4YUwUXVGxqOhauXrdl85l7JsgonSQSbpXAEpkn+uf6k2lVakY0d
 RkCx1iaKebi0PcYoZ996hIcjW2eiPtohBnt7UGtePg5Xx4tmx0eY8pMpfCxfjI77VJbG4jUXy0H
 FKDrc+3JIMgFqhkwQkngi1jwiEi72mWQT19ivSNr4AGkXWH+RUxniMO6T0utdnCiezD7fuhCMKu
 RxhcZh862kVvksOX+ofrJw1w3S4cY3XUVaS09qu7xnOBsuJTkUzg8exuBA/MdCNLgn2B1mMuDiA
 hdOQLwvInXUn5SC+hRKlX+/k=
X-Received: by 2002:a05:7300:80ca:b0:351:2958:1740 with SMTP id
 5a478bee46e88-389f63ff12amr229556eec.37.1797031719245; 
 Fri, 11 Dec 2026 15:28:39 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net
 ([2804:1b3:a800:cdd0:dd60:6cdf:dbc4:2f17])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f7736b59sm197947eec.29.2026.12.11.15.28.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:28:38 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: neil.armstrong@linaro.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 LW@karo-electronics.de, Fabio Estevam <festevam@gmail.com>
Subject: [PATCH 1/2] dt-bindings: display: simple: Add EDT ETML1010G0DKA panel
Date: Fri, 11 Dec 2026 20:28:30 -0300
Message-ID: <20261211232833.1103571-1-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the EDT ETML1010G0DKA 10.1-inch 1280x800 LVDS panel.

Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 .../devicetree/bindings/display/panel/panel-simple.yaml         | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/panel-simple.yaml b/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
index 11d4a8275ecd..b6cf85591afd 100644
--- a/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
+++ b/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
@@ -135,6 +135,8 @@ properties:
       - edt,etm0700g0edh6
         # Emerging Display Technology Corp. LVDS WSVGA TFT Display with capacitive touch
       - edt,etml0700y5dha
+        # Emerging Display Technology Corp. 10.1" LVDS WXGA TFT Display with capacitive touch
+      - edt,etml1010g0dka
         # Emerging Display Technology Corp. 10.1" LVDS WXGA TFT Display with capacitive touch
       - edt,etml1010g3dra
         # Emerging Display Technology Corp. 5.7" VGA TFT LCD panel with
-- 
2.43.0


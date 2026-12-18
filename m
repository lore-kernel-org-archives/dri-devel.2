Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362FB606A682
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:29:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=XHGYfpCx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 85FB311399D;
	Fri, 18 Dec 2026 18:29:29 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3652911399F
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:29:23 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 73076C0A2A6;
 Fri, 18 Dec 2026 18:29:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 5C2166044E;
 Fri, 18 Dec 2026 18:29:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A6D62103C1006; Fri, 18 Dec 2026 19:29:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797618554; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=tsyT9UkgZUnEvtl0GenIXAAo6A0yW3kqH8gwmnKsbqo=;
 b=XHGYfpCxkB9luOyzYPxCDDyKVqE2BgePGMOyqGWSIY5slrnPyqHxHB/HBiR/h16+lbDlin
 zdhzK7H+Oxl9DE18E3PVU39ofQ1eS/lWHTHVFyyqvtFTHqTaSDpiGr4Fx9HihVJZ922H6R
 5wTqdkH/vDeiUQfGTj7mC6L/qNMNTRzy46bhN3lopMvnIB6xeSFJjCZHRgTiv08ZroKcGr
 u+D/6++iXpQchTcYbdVbOM93kZ99RLB7nMK4H6ZErCKZlVdFCcJk3QDZmD9Um6rU8PnNoJ
 wDDN7QJJwJyTfzpWhHiPXiXNsJRnqBnIvmR/+DYcQGQlKTpnSX+F9VD6ifOG4g==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:27:57 +0100
Subject: [PATCH v8 08/42] drm/connector: Export drm_get_colorspace_name
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vkms-all-config-v8-8-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
In-Reply-To: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
To: Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
 Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Lucas De Marchi <demarchi@kernel.org>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Louis Chauvet <louis.chauvet@bootlin.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Kory Maincent <kory.maincent@bootlin.com>, sebastian.wick@redhat.com, 
 victoria@system76.com, thomas.petazzoni@bootlin.com, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, markyacoub@google.com, 
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=776;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=f1Loa0fdvEA0R3pGohdI29ihXskWhmvP5K8SJUnKikc=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs2tIpht+UPfvsOLcoMvh3QzpeKxxVLxhpaE
 3JIEirJehqJAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7NhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOLHgRAAhnOHvUSw+CFAJeYmhiYETZ8IFEg1DGH
 NFoNBIgiA5Z5DDVJe6hptrHCT5FAqzARug8EQerRJ0jN2LT6sBCIgeFTQrLbXiMrJ+Mki2Lox6k
 SSYuWVvIzmyyqUUL/jhyrdqtOqgtbJ3tWBO5NZ8AKqNBBKZV8dslS/+H6zRqt/cwT2GBEvHYvfD
 FE/p81ncXGjjY6iZiWa1svvT+JD/Vyy0B9icemxvetRPDh7l6ob7s1sCwwdHUvatkD+FFKN5R6j
 xlD2u/AKVagMAzgf8yhYdHVu2h/m+wscVRDHXRgi22hLn4HCc50O02OidG27gsjgKqeQwJCL5C6
 aYKLfDgpYl2hHeP/zGMXy4CL0I0t4rzZ+22g52PLQFP9avM5ydo4CrHtPaQgkjNCEiEDPxzk0FR
 0dYTYXexLP9Z46YXcWRezGqIlJUN6FFGrgYpSGQdx9MBeWkjrbegqBTffoMp0F5lS9U16GOM1Ly
 q21Ih9vV+tM5CHgWD/B1CpyuFowlRKzvbDBmPLf2/UYs8Hag3FKa4awC2dIGtC2Pw86cQwYfaLZ
 RgCrRjt5stnceFkKshQjPdR3Gcku4RVJtQ8fNyjrDvGOtK8F62PlPfXzosnA6xniWDg7Eg4vT/1
 MdDjzMQJDKo6I4m62nqetWIbviHvBhers5ZjLs86hH8PA9eoxZL0=
X-Developer-Key: i=louis.chauvet@bootlin.com; a=openpgp;
 fpr=8B7104AE9A272D6693F527F2EC1883F55E0B40A5
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Export drm_get_colorspace_name so it could be used by VKMS

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 drivers/gpu/drm/drm_connector.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/drm_connector.c b/drivers/gpu/drm/drm_connector.c
index da0b16f25ac4..e604d9ea3058 100644
--- a/drivers/gpu/drm/drm_connector.c
+++ b/drivers/gpu/drm/drm_connector.c
@@ -1531,6 +1531,7 @@ const char *drm_get_colorspace_name(enum drm_colorspace colorspace)
 	else
 		return "(null)";
 }
+EXPORT_SYMBOL(drm_get_colorspace_name);
 
 static const u32 hdmi_colorspaces =
 	BIT(DRM_MODE_COLORIMETRY_SMPTE_170M_YCC) |

-- 
2.56.0


Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B85A8606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:44:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kmn.io header.i=@kmn.io header.a=rsa-sha256 header.s=purelymail3 header.b=XKNQC5/b;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=CbZTfLtY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0965410EC9A;
	Wed, 23 Dec 2026 08:44:29 +0000 (UTC)
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D60EE10FB7B
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 21:31:56 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=XKNQC5/bTLupIccM11g5usVulysGEfunx//JzYc2MgQYlQ09LJSP8tPjAhAQtiqE8BHkkPu1TP3CnApT8ybi6oFjeOXuGwV6hyClqAXkfRQcjDiYIFEatnoOd8l1r+e4spl+bf+Pg11/Xue65uFbXRIsc6XH3iK1QEz28U0+eshGU/8O33CXoWq/RrSBePY5cyYLDYm8dUuJzghRnpQZTjh483wlYKwkeKJaTsDxIety1fa7vhUNCqn+nguhntF/5v0SPmZRQ/CxwihjGqR0K20mMMk5gytVzOh2KsDtnPkeL9xemiZL1uEN/s4rDzBXTCF5a93Hrwvjgv4UFzJWZQ==;
 s=purelymail3; d=kmn.io; v=1; bh=G2TAe8R9eWAM4MwXYs8FkAKm2iGtWrI245m+zptT/NI=;
 h=Received:From:To:Subject:Date:Message-ID; 
DKIM-Signature: a=rsa-sha256;
 b=CbZTfLtYY18T+bujG5E7Z9yEAW10ojhB5mlK5X+JUm0bvvO0UE7H9K4OfQfNuyb/9/OCecZ8EvXuw8lkkgwwM4/uH68Edy11OeRUrt3BDDJbLRoMwcmZw1mTO9+hc14jnof/UKSzaKPQtu5Cxl7X13EXdIhOO0qyxizbDAjAG/7l/uQilEPgZ2bF1v+dDaXGsuf2qT8VYDDmvzWgcEcQCnf9GvM3HWOrjbVWeS70xh7nKAXbWoeMLoVO+gYaMl4iIsgRjfVGXtWF8Q0/GlGyzoHdXxya3uuUPbslTxdyEFbwiVrlPbo+l6JgEjs1ILzhUKPzgSWY7mh7F9luPD/dMg==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=G2TAe8R9eWAM4MwXYs8FkAKm2iGtWrI245m+zptT/NI=;
 h=Feedback-ID:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 79623:10953:null:purelymail
X-Pm-Original-To: dri-devel@lists.freedesktop.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -598162944; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 22 Dec 2026 21:20:32 +0000 (UTC)
From: Alexander Kamanin <alex@kmn.io>
To: Patrik Jakobsson <patrik.r.jakobsson@gmail.com>,
 dri-devel@lists.freedesktop.org
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, Dan Carpenter <error27@gmail.com>,
 linux-kernel@vger.kernel.org
Subject: [PATCH 3/6] drm/gma500: clean up the Oak Trail HDMI connector on
 unload
Date: Wed, 23 Dec 2026 06:20:15 +0900
Message-ID: <20261222212018.3011767-4-alex@kmn.io>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222212018.3011767-1-alex@kmn.io>
References: <20261222212018.3011767-1-alex@kmn.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8
X-Mailman-Approved-At: Wed, 23 Dec 2026 08:44:22 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

oaktrail_hdmi_destroy() is empty, so the HDMI connector stays on the
mode config connector list when the driver unloads, and its memory is
leaked. On a Fujitsu STYLISTIC Q550 (Oak Trail) the unload warns that
the connector list is not empty:

  WARNING: drivers/gpu/drm/drm_mode_config.c:755 at drm_mode_config_cleanup=
+0x28c/0x2e8 [drm]
  Call Trace:
   drm_mode_config_init_release+0xd/0x10 [drm]
   drm_managed_release+0x7e/0x128 [drm]
   devm_drm_dev_init_release+0x57/0x78 [drm]

Clean the connector up and free it, as the other gma500 connectors do.

Fixes: 1b082ccf5901 ("gma500: Add Oaktrail support")
Cc: stable@vger.kernel.org
Signed-off-by: Alexander Kamanin <alex@kmn.io>
---
 drivers/gpu/drm/gma500/oaktrail_hdmi.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/gma500/oaktrail_hdmi.c b/drivers/gpu/drm/gma50=
0/oaktrail_hdmi.c
index 5a6132176086..50bd6f23072d 100644
--- a/drivers/gpu/drm/gma500/oaktrail_hdmi.c
+++ b/drivers/gpu/drm/gma500/oaktrail_hdmi.c
@@ -602,7 +602,10 @@ static void oaktrail_hdmi_mode_set(struct drm_encoder =
*encoder,
=20
 static void oaktrail_hdmi_destroy(struct drm_connector *connector)
 {
-=09return;
+=09struct gma_connector *gma_connector =3D to_gma_connector(connector);
+
+=09drm_connector_cleanup(connector);
+=09kfree(gma_connector);
 }
=20
 static const struct drm_encoder_funcs oaktrail_hdmi_funcs =3D {
--=20
2.56.1


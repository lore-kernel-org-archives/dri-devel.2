Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16278606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:47:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kmn.io header.i=@kmn.io header.a=rsa-sha256 header.s=purelymail3 header.b=f2u3uwZu;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=h2HmRlif
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6A85210F0ED;
	Wed, 23 Dec 2026 08:47:07 +0000 (UTC)
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5ECF110FCA2
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 21:31:57 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=f2u3uwZu2nY1JkXnFmb60G8lQNkfECgXvpHKTneUukRucthSikzrhhFtPErIkrCffZUofov8pxP3mD+TMOpEriYDrbNYt7VV6IgD1qzpdXpnDMWa0LK2qrcFXKqa9Pd4JR3HxjfVWeqL48GcWf1RQGgdkWQm2/CwtEomgR6bFqgElNyqwGNgm1UzYF+3RHwdLBesmS7+7K7sU3IInnSx4l7HFEWtVHzkFc6RrGa6sNjK+MjWnA99i+lTK1oxYcpUiyIuV2h/TIsbCGSsCEimSvsQz4msn3BGT7nPYIrgrMHpZOsiIYhbOdvUrv1dPlP0wonluuk95n+ytCyUO4p4Xg==;
 s=purelymail3; d=kmn.io; v=1; bh=mBcOp4L718izIK8skl8ApPNoe5pyvJtQs1oJ4V+NvUg=;
 h=Received:From:To:Subject:Date:Message-ID; 
DKIM-Signature: a=rsa-sha256;
 b=h2HmRlif6rE3hgsscyPJ4eDuz05qYBC8ni39t7Tpqcz/TsfEVGKQ7G1lIxSorpjErpthU3TQJI/Xg6mbW2Cms2bPBo+cAahwShLE6VPIEB5r8MVZSokqZkbfVyh92eHKawCJ3PWMl+a7PqH92KACfWFjrxDE4Es0iBFAvIpchh5q92iWHD8kUAUpd384P4RlPPXuzna9RHxjsBxbjg9Rfvhju5H3qQ957SaGTrvEABvzVcDB94qBp1CNg3ngAzmceLcqzrxH72Eu2CilTOaRAcfBWPGkUCu8ejc62bZ3kNm94geKNXOqPdeZYzX2gos883+DrMqLA1wNeo2aWeFOyw==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=mBcOp4L718izIK8skl8ApPNoe5pyvJtQs1oJ4V+NvUg=;
 h=Feedback-ID:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 79623:10953:null:purelymail
X-Pm-Original-To: dri-devel@lists.freedesktop.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -598162944; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 22 Dec 2026 21:20:34 +0000 (UTC)
From: Alexander Kamanin <alex@kmn.io>
To: Patrik Jakobsson <patrik.r.jakobsson@gmail.com>,
 dri-devel@lists.freedesktop.org
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, Dan Carpenter <error27@gmail.com>,
 linux-kernel@vger.kernel.org
Subject: [PATCH 4/6] drm/gma500: free the Oak Trail HDMI encoder on unload
Date: Wed, 23 Dec 2026 06:20:16 +0900
Message-ID: <20261222212018.3011767-5-alex@kmn.io>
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

The destroy hook of the Oak Trail HDMI encoder only cleans the encoder
up and never frees the gma_encoder, so every unload leaks it. Use
gma_encoder_destroy(), as the SDVO encoder does.

The LVDS and Cedarview encoders leak as well and are not changed here.
Some of them need more than this: for example, the Poulsbo LVDS encoder
also leaks its private data, and cdv_intel_lvds_destroy() and
cdv_intel_dp_destroy() still use the encoder after its destroy hook has
run.

Found by code inspection.

Fixes: 1b082ccf5901 ("gma500: Add Oaktrail support")
Signed-off-by: Alexander Kamanin <alex@kmn.io>
---
 drivers/gpu/drm/gma500/oaktrail_hdmi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/gma500/oaktrail_hdmi.c b/drivers/gpu/drm/gma50=
0/oaktrail_hdmi.c
index 50bd6f23072d..92f3457f09bf 100644
--- a/drivers/gpu/drm/gma500/oaktrail_hdmi.c
+++ b/drivers/gpu/drm/gma500/oaktrail_hdmi.c
@@ -609,7 +609,7 @@ static void oaktrail_hdmi_destroy(struct drm_connector =
*connector)
 }
=20
 static const struct drm_encoder_funcs oaktrail_hdmi_funcs =3D {
-=09.destroy =3D drm_encoder_cleanup,
+=09.destroy =3D gma_encoder_destroy,
 };
=20
 static const struct drm_encoder_helper_funcs oaktrail_hdmi_helper_funcs =
=3D {
--=20
2.56.1


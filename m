Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF86606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=anw3Hhj2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE023113462;
	Fri, 11 Dec 2026 15:17:36 +0000 (UTC)
Received: from out203-205-221-190.mail.qq.com (out203-205-221-190.mail.qq.com
 [203.205.221.190])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8292D10E935;
 Fri, 11 Dec 2026 15:17:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797002242; bh=R5OcJKIoc7UZ6SxitYvSiJSHe0rQIIL++UAR7CQCbQk=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=anw3Hhj2uWvtr1O1/0mYthjn7cGdEhkyDLEr6YN4GSN6QqroZ80/cKM4MZmb1AMA2
 rtXf+3hgYPDqzKG/oXd9UyMnSJ+8vPk3l3Tx2ZWb6YT/mJhWXspm684jZ8KYcMqQbF
 MzIhDSoGkzGPwKp/uahp/FUUOTpQ8PXUy4bh4SRU=
Received: from ThinkPad-T14 ([240e:428:9025:7fb5:e2ec:2bb4:b99:b9cc])
 by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
 id 4523A40E; Fri, 11 Dec 2026 23:17:18 +0800
X-QQ-mid: xmsmtpt1797002240t53pqed8u
Message-ID: <tencent_A63E093BDDCB443DE2FB19F48ECDDBDA1205@qq.com>
X-QQ-XMAILINFO: OIeN1+m+Hfkg0NKpDnt/eDJ01dfDy2eQ13sQ+i4B29CM77l0H7tzzK3ug09GN9
 9sVOfXrjpRw12gt4meVNOFmG+Wl0QLdgSvb3l+j8jdqxZGYI8bI1024Yo4QX6Cxb8k7IS0gm5rN6
 k8tqHl0cJw5ec8A4+3VAcMABJMstc4CcCBu+ML7zkIw/rcxq4/IANGuVjnrNP35CPJ9dzZrSUeir
 qcALIgJxsUyswjFVwDZ84Cyx7oSn5reC9jr0GqkTkDqPG94rjrzXiQ6MOgdqiR0/dFNOA6FEwc8M
 zc/a8NLbgOxhk1We5emU6vXEiSLAM/Jr6OL6Q7h/lgJXjjYXB6sR4rGsU180wCqQmH3Z1YrINw9P
 mRbt6q7Ftc0vd6a4TnQ6ybR1dV2xBAoe5LsmMZf7VP3OS85ZMFUqZz8FYJEOQUbRVHA7P8PiispT
 QwyJHrEuA+TjhxEYCz8Mi8kyQgAIfgh9fiHckD4T8Djqg8+NbFS8OJkbzOSFs8QM/y8Xt4UrJPqH
 6anFVgifCneYGacr56b0s34MQQ5mWdyWNU79DVNkmtmHPAQlfYpcvRzBh6zw+R4qgBV2XDmB1xlT
 /yvE4M89dFoHwBQ4QYjw7ZoGxDlX5AGRAzcg3lPToy0YH1HFmn4rf0wb8EciyHSLkSwrykED4PEg
 2FnXpviOl10W/oSVKxQNsJR3fIb8EqkzAv4BXTIpAFsLO8TInQCbyGY7Td85XjxULO4uXdYZHC9N
 3ivlK1y44vJTuFriqb7pT0rBHVglu21fEENojRgxtNxg8uoTDOxfW5qRhEGFVow/tB1149CNkXUK
 HBMLKdtcbhSoc/9EoqF2G0Euw30gUXLb1ztedmeNCNaj6DTjteEKwK/ENIm9gvnVr7FjLCoQ5W+k
 TrcoCsWn4+ZrtBAQii4vH2DHVzpob5QUvqSFnA4wI+qMzc6nyIVGo7TIYNdHj7cqtAiZjRaZKvQ5
 OWZ3gQlK29QQrC79Q0LGecIUWb4NrrJXubW1KiY91Dewxapz4idSoT3mhJCdxaCQyLvtrKe+VdOq
 6Wr+N2jNY1HxAbMPOC
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Yitian Shao <fighters390@qq.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH v5 3/5] drm/i915/display: Check gamut metadata DIP support in
 LSPCON HDR detection
Date: Fri, 11 Dec 2026 23:17:15 +0800
X-OQ-MSGID: <20261211151717.178036-4-fighters390@qq.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211151717.178036-1-fighters390@qq.com>
References: <20261211151717.178036-1-fighters390@qq.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

intel_lspcon_detect_hdr_capability() asks the LSPCON whether it can do HDR,
but not whether the port can actually transmit the gamut metadata DIP. If
an LSPCON is hooked up to a port without that capability we would advertise
HDR support that cannot be delivered.

Refuse to claim HDR support in that case.

Reviewed-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
Signed-off-by: Yitian Shao <fighters390@qq.com>
---
 drivers/gpu/drm/i915/display/intel_lspcon.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_lspcon.c b/drivers/gpu/drm/i915/display/intel_lspcon.c
index 9ceabbc..797137d 100644
--- a/drivers/gpu/drm/i915/display/intel_lspcon.c
+++ b/drivers/gpu/drm/i915/display/intel_lspcon.c
@@ -137,6 +137,11 @@ bool intel_lspcon_detect_hdr_capability(struct intel_digital_port *dig_port)
 	u8 hdr_caps;
 	int ret;
 
+	if (!intel_dp_has_gamut_metadata_dip(&dig_port->base)) {
+		lspcon->hdr_supported = false;
+		return false;
+	}
+
 	ret = drm_dp_dpcd_read(&intel_dp->aux, get_hdr_status_reg(lspcon),
 			       &hdr_caps, 1);
 
-- 
2.53.0


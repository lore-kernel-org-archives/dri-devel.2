Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E00606A684
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J/uVASA8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6EF7B10F036;
	Wed, 23 Dec 2026 10:11:37 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2786F10F036
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 10:11:31 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN7pEu81019991; Wed, 23 Dec 2026 10:11:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=HeuqA9sokQb+jahhOSfJ2d
 fvE1x0ZBdxUBVPg/7/VUQ=; b=J/uVASA8lqtAGzGvDxBGrg8vreWHdJePmFZF7u
 4T8mrNWCYf39npDSiFnPV0dRtoFcPcywE7iwmzWRiF2pB2wLfT1RDZo2NwbAFHvf
 qwZ/Lc/CHtbL8e/fLi+I1OlOzrv7oZhjIxpJ5nj9qQzQyCWxGfAFBj438HHOzB59
 1daNDMfrwz+78ek3hZGNjF01RmUUlVpdIqgQqjJbeQQH8QOlO3kJTrP755R6ZZKf
 0haSOC7NZ/T7OwPrPghEe4Q7wUU7OIFEHho1KHHjC/CjcBitgGOGjtCOplhjreQo
 pNMfeocDuxXJh/++nZv6lmuncbx3UsNN4v0sZyw6ytjWeMkA==
Received: from apblrppmta01.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr8q1rts3-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 10:11:19 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
 by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNABF7q2468720; Wed, 23 Dec 2026 10:11:15 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-arpisain-hyd.qualcomm.com
 [10.147.248.17])
 by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6BNABFUu2468708
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 10:11:15 +0000 (GMT)
Received: from hu-arpisain-hyd.qualcomm.com (localhost [127.0.0.1])
 by hu-devc-hyd-u22-c.qualcomm.com (Postfix) with ESMTP id 1CE4568E;
 Wed, 23 Dec 2026 15:34:16 +0530 (+0530)
From: Arpit Saini <arpit.saini@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 15:34:15 +0530
Subject: [PATCH v2] drm/bridge: anx7625: Fix register access in low-power mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-latest_tag-v2-1-e95c93d5c976@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAJ6cK2sC/22MwQqDMBAFf0X23EgStdqe+h9FSkhWDaix2TS0S
 P69qedeHsyDmR0IvUWCa7GDx2jJujWDPBWgJ7WOyKzJDJLLM7/Ims0qIIVHUCPjHSqNjTEdV5C
 FzeNg30fs3meeLAXnP0c7it/7NxMFE6wVDTdVWw28ljdHVD5fatZuWco80KeUvgrF8OerAAAA
X-Change-ID: 20260924-latest_tag-08eace5dd80a
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Xin Ji <xji@analogixsemi.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, ayushi.makhija@oss.qualcomm.com,
 rajeevny@qti.qualcomm.com, Salendarsingh Gaud <sgaud@qti.qualcomm.com>,
 Arpit Saini <arpit.saini@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798020256; l=2112;
 i=arpit.saini@oss.qualcomm.com; s=20260929; h=from:subject:message-id;
 bh=+Uza6+t/UAIdJRjcAqtUXYZrruOhtKFJVq4GQbYJNak=;
 b=0KnR66MrTqvnmBhtMX5c8Zp4mRjTUUzU3QkWOy491Siw7kPzMSWZh6r7LyEvJvK/I76SrN0lr
 Vv0K7WkO+q+AOTgZeSwumItMMyBcinMQA2253Wqxem/MnRV+CINZ/vy
X-Developer-Key: i=arpit.saini@oss.qualcomm.com; a=ed25519;
 pk=hAgg8uNgzV2UIXcMolGFuWsdQLeg5F/siao+So2kbBc=
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-ORIG-GUID: jFGBwIBfZM5RMu8xPfMqs-Dfhs1LPQsd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzOCBTYWx0ZWRfXz2dIxTZ8Q3nt
 W7R3BJ5snwDO6V/rAGiYmRKjH1JAfg98z9m2Je02WBGSyzHJFwdgiqDxkzxZdT3SyLPEejwPU5b
 AgHCDhyWzDvsEaEAEjX+ouOmUCIeU64=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzOCBTYWx0ZWRfX60Gl7byNm0P2
 VaSEo+qztKyVhvfsCxUV0lScDAPvGGlJL96kP5JRyiQGGIc4od6KPgenLLEG9w02/BUCnPOzks/
 OENx+bJrItwFb4FWN2pmxQ7LQtM3KzWEmG8j4kqt18gwsRsKx+USJGTjGWmtrvMmioEotRdEPOE
 ryF5dgysq8nbAmUMsMt+tYGLyMgwaPkuQAzCudjnnXNnHhRBmQNqFQ/bH9E6eEN/iJfHSI06Isp
 96CsSJ6vPkwJtnMJqApnILJvNB+AFgzUTLikplOaVtgmGQo1HRKyHepFhXX/Aep1pk3T30pbN3G
 3cKCNgJtQ3lyfL3XZzINgiS5jTep3uPX2lGvwvYF+rWLLzqnMOx4H8fN0VdZf5zFa8LuyhwNWWq
 5JmeZXAN971z+D1kOdiC7xa9zOFrqhDz18tP70h3l6ybvAQbBZb5og8OkN/C1IUvoVT2xZor5KI
 8n+xYkNhpg3HTw81OtA==
X-Authority-Analysis: v=2.4 cv=eZ6o7LEH c=1 sm=1 tr=0 ts=6b2b9e47 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=P-IC7800AAAA:8 a=EdbooKlVEEa-Xw8XUw4A:9 a=QEXdDO2ut3YA:10
 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-GUID: jFGBwIBfZM5RMu8xPfMqs-Dfhs1LPQsd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 suspectscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230038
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The INTERFACE_CHANGE_INT_MASK register was accessed outside the
Type-C initialization path added for minimal Type-C support.

On platforms without Type-C support, this causes the driver to access
the RX-P0 I2C client while the ANX7625 is in its low-power configuration.
The access fails during probe and results in errors such as:

[drm:i2c_access_workaround.isra.0 [anx7625]] *ERROR* fail to access i2c id=3f :39
[drm:anx7625_i2c_probe [anx7625]] *ERROR* fail to write i2c id=3f :43

Keep the interrupt-mask update within the low-power-mode check block.

Fixes: f81455b2d332 ("drm: bridge: anx7625: implement minimal Type-C support")
Reported-by: Salendarsingh Gaud <sgaud@qti.qualcomm.com>
Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Signed-off-by: Arpit Saini <arpit.saini@oss.qualcomm.com>
---
This is a resend of v1 with no functional change.
---
Changes in v2:
- No functional change; resend of v1.
- Picked up Luca's Acked-by.
- Link to v1: https://lore.kernel.org/r/20260924-latest_tag-v1-1-7150d373f042@oss.qualcomm.com
---
 drivers/gpu/drm/bridge/analogix/anx7625.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/bridge/analogix/anx7625.c b/drivers/gpu/drm/bridge/analogix/anx7625.c
index c3af88e14f8b..00f2132c7c47 100644
--- a/drivers/gpu/drm/bridge/analogix/anx7625.c
+++ b/drivers/gpu/drm/bridge/analogix/anx7625.c
@@ -2930,11 +2930,11 @@ static int anx7625_i2c_probe(struct i2c_client *client)
 
 		pm_runtime_get_sync(dev);
 		_anx7625_hpd_polling(platform, 5000 * 100);
-	}
 
-	if (platform->pdata.intp_irq)
-		anx7625_reg_write(platform, platform->i2c.rx_p0_client,
-				  INTERFACE_CHANGE_INT_MASK, 0);
+		if (platform->pdata.intp_irq)
+			anx7625_reg_write(platform, platform->i2c.rx_p0_client,
+					  INTERFACE_CHANGE_INT_MASK, 0);
+	}
 
 	/* After getting runtime handle */
 	ret = anx7625_typec_register(platform);

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20260924-latest_tag-08eace5dd80a

Best regards,
-- 
Arpit Saini <arpit.saini@oss.qualcomm.com>


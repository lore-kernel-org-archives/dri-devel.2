Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 779F7606A337
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:22:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=OpAhfWD0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD5E310F604;
	Mon, 21 Dec 2026 13:22:25 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7704710F604
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 13:22:19 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4ed8035aad4so1691030f8f.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 05:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1797859338; x=1798464138; darn=lists.freedesktop.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=CgfD9xQ4dZW8Z9pqw6QdFl/EUW+22lbWFx5EnTfV6Fc=;
 b=OpAhfWD0YeEEQKK8JUshEPSvKhhONxtnQ60uYKYsoOHhJogk6wm3b658xaGbxPBRx6
 kkU2ZUclnVSK5eH5UWSme7zdPT+tNwXeqsf+IVGyvQ5cVbgjmBj5gomd/jVdWKRmjGev
 GyJiIrLYE4v9BGD+2kuU16pazOOWo3oG9QfXdG+oniItzva0g7w6IhQM6E2h7MFGAAmX
 YiUSn6gJaxV9E3ca9pjBEb9j57xZtlyfjqOhs9PGNVQWvq97R9OvjqkuIrvWmZ5f22/w
 8VTUSfMWhUsHfUDrUZnYCbMcZRu1KQVT16oK7faa/XyI0WIxR70yNSbW1Oz0vzciIfYk
 yo5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797859338; x=1798464138;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=CgfD9xQ4dZW8Z9pqw6QdFl/EUW+22lbWFx5EnTfV6Fc=;
 b=Tj1AbTue0BocRxcQ0wIoSGTuw12+OTGFewPjQUBd7uct0f74ZmR3yfYs5GgOE3s7NW
 AUWBh61xQHYLuZBIuqs4nvvxwloVCkTQUhGiJ3wJFj+us724I9+J6vwiG5DKdKHwE0F/
 nF44s9/zZ5w58QPMDmBbZj6mqA6xZE8fA0Y3ldbfqdvk85ye9t/I42LxE60Con+ADm0I
 5BLj8k+iTgggIyaetUYEn7LrAk1ZidXNxfD4smF/rs2PmHM6QGcXD/fWrQO8+FzeLOhs
 dIkSYx510qtBe3SxzpWzZADPQM+NooBjni+esFYKau6UoS0KPsDyIPYMZaumXAuCNTDc
 6Oeg==
X-Forwarded-Encrypted: i=1;
 AL+hErHp80WeIACabNjgzeGBCdQiFLeW1+Je7T0xXKucyMiW956No5ApRlDbvJxMSAGNhBGpYmfzynv3Bp4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHjANn0IPkfW9+IQVdNISVsEyAHE0oE9MikU2TNbtMtWMc4YBf2
 9fSXxUr0/VLzM2hUlPBbKnNG6c5KsSb31DnT38/w5WRddZEgzlWPgSgDVoiFY05v5zo=
X-Gm-Gg: AZFdTZdSQH0StsylYW8Bet8+5aXaJtlfbgjbZQHNMrpk0MNjIgb0n4G0JAsupS99+3A
 X0LlH0LG1+jvZTsVVEoFip1ahMxAEr/tyaSeYflwYD5lNnVnBwPi7eHJn2AQeoR+aMB/h/ZkhxY
 DaiDUGKIRseI/lF+vDAggN02Z/CdvZ6SlRRgaSnzqNKzjUoAebZbwaX0XVgG26PrLnSdx63xlvG
 FKHlSoyRDRF/+mGGGHUsuvW/0uc3hx+9z5VNi8p9IZJKpOBX6AmDCaRvgk8EhWRo4i1bS4ZDe9n
 9KuqqN+ZqCRNgE4fc5x+McHeF9e2knaWDmgwq0c0RRhOOtCxBbGsD5JhcWAaIAF8qw7Ws1aPNit
 DhTbKytrYHJUjDx5mcNPCXo9NWShzR3LJl2pmplPDMZhJKJrQVsdTGDZuu6wtO0L8YavwPBb+hq
 SfK63zM4U93AYgktqB9JlGWzXuFkX8ZMwGQUYHeQHmGNYvgGjdCmmPqZ8TZBmnieYjGOaVUeM2d
 F+WVuKqu9G21n8uDSkLQDzkwAiWqTG8YuH3QUvRA40QZfc/xusqlruE9qrd2Vbb1DAaqTwvnsy0
 SQcnPAp4TdewqEqTXYwhKch7meLldWoE1Fvco7U/yc4IJg75H8oTuAvA0vBg4CdCylX+m4OvWul
 B7K4VBoXoB9NPgxIFS8tsSxogn8yLqpQg/xS84dZBuJuClnIWq58=
X-Received: by 2002:a05:600c:8716:b0:4bb:5345:606b with SMTP id
 5b1f17b1804b1-4bdb28d173fmr108041195e9.31.1797859337727; 
 Mon, 21 Dec 2026 05:22:17 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae.
 [86.98.194.229]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb102b098sm159086375e9.7.2026.12.21.05.22.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 05:22:17 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 21 Dec 2026 17:22:06 +0400
Subject: [PATCH] drm/edid: Add a quirk for sinks with SCDC but no SCDC_Present
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-edid-acer-v277u-scdc-v1-1-63b6c2a0ac48@flipper.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CQAxA0auQrm1iG5DgVYyLodPRskAzFUJCu
 DuDLN/i/xVcs6nDvVoh62xun7GALhXIO4wvRYvFwFe+ETOhRosYRDPO3LYTukTBlJq6awIrUQ0
 l/WZNtvy3j+dpn/pB5Xe8YNt2/MzMPHgAAAA=
X-Change-ID: 20261221-edid-acer-v277u-scdc-ff5495a2e114
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Jani Nikula <jani.nikula@linux.intel.com>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2551; i=alchark@flipper.net;
 h=from:subject:message-id; bh=2K+CGCJlEbeAgcVy9AtkTzlPXiVaNYxc39beUj43idU=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRrarC771MTYNF7xXe04Pbyewo7gxvVgnTNy5tWJ7qaM
 7DklMZ3TGRhEONisBRTZJn7bYntVCO+Wbs8PL7CzGFlAhkiLdLAAAQsDHy5iXmlRjpGeqbahnqG
 RjrGOkYMXJwCMNXXmRj+ad3ObAxoFnt5yNbnTRkDZ+vLMzNFM0tP5ewUPD6vldf6ACPDHrbvDGf
 CL2ZcaDjHbL3I0ZBtis+lNMvioC4HqZDg2y6MAA==
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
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

The Acer V277U claims a Max_TMDS_Character_Rate of 600MHz in its HDMI
Forum VSDB but leaves SCDC_Present clear, which bars the source from
scrambling and caps the link at 340MHz. Its preferred 2560x1440@75Hz
mode then fits only at 8 bpc.

The monitor does implement SCDC. With SCDC_Present set through an EDID
override, 2560x1440@75Hz came up at 10 bpc (371MHz), scrambled at a
1/40 clock ratio, with the sink reporting the scrambled stream detected,
all three channels locked, no character errors, and a stable picture.

Add a quirk that treats SCDC as present, and apply it to the V277U.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
This is a companion to the HDMI state helper fix that rejects rates above
340MHz on sinks without SCDC [1]. With that fix, the Acer V277U runs its
preferred 2560x1440@75Hz mode at 8 bpc. This quirk lets it run that mode at
10 bpc. The two patches are independent of each other.

Tested on a Rockchip RK3576 (dw-hdmi-qp) board.

[1] https://lore.kernel.org/all/20261221-hdmi-scdc-max-rate-v1-0-d0c2a13cb690@flipper.net/
---
 drivers/gpu/drm/drm_edid.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index cb1e9e522d28..d06a7b01feda 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -97,6 +97,8 @@ enum drm_edid_internal_quirk {
 	EDID_QUIRK_NON_DESKTOP,
 	/* Cap the DSC target bitrate to 15bpp */
 	EDID_QUIRK_CAP_DSC_15BPP,
+	/* SCDC works, though the HDMI Forum VSDB leaves SCDC_Present clear */
+	EDID_QUIRK_FORCE_SCDC,
 };
 
 #define MICROSOFT_IEEE_OUI	0xca125c
@@ -184,6 +186,8 @@ static const struct edid_quirk {
 } edid_quirk_list[] = {
 	/* Acer AL1706 */
 	EDID_QUIRK('A', 'C', 'R', 44358, BIT(EDID_QUIRK_PREFER_LARGE_60)),
+	/* Acer V277U */
+	EDID_QUIRK('A', 'C', 'R', 0x0669, BIT(EDID_QUIRK_FORCE_SCDC)),
 	/* Acer F51 */
 	EDID_QUIRK('A', 'P', 'I', 0x7602, BIT(EDID_QUIRK_PREFER_LARGE_60)),
 
@@ -6334,7 +6338,8 @@ static void drm_parse_hdmi_forum_scds(struct drm_connector *connector,
 
 	info->has_hdmi_infoframe = true;
 
-	if (hf_scds[6] & 0x80) {
+	if ((hf_scds[6] & 0x80) ||
+	    drm_edid_has_internal_quirk(connector, EDID_QUIRK_FORCE_SCDC)) {
 		hdmi->scdc.supported = true;
 		if (hf_scds[6] & 0x40)
 			hdmi->scdc.read_request = true;

---
base-commit: 69c77d089100a3016a24a3c58e3ec6accc5f5ba1
change-id: 20261221-edid-acer-v277u-scdc-ff5495a2e114

Best regards,
--  
Alexey Charkov <alchark@flipper.net>


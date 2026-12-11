Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B664F606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:17:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=SbYtw2n5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6888010E33C;
	Fri, 11 Dec 2026 15:17:30 +0000 (UTC)
Received: from out203-205-221-235.mail.qq.com (out203-205-221-235.mail.qq.com
 [203.205.221.235])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3607610E33C;
 Fri, 11 Dec 2026 15:17:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797002241; bh=cq5fvr/XhYoEty228aTIF8W++wbqTGZw0rCJWVYSFRc=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=SbYtw2n5nJCHV7Y0moCE44ifPLNcqKpwIzCKMLpmPzq2PXL/Gry8wOfsnHRKp7JkF
 rhckHhe/wuDwZu7O9Oe8HEj/0410K342JEWU94XHiKjnU03YcTDvnNt35xVJITVVsf
 1zhNZ4h1TV97gd2hQSp0wVN0dQwYtZWJZvTIK6Pw=
Received: from ThinkPad-T14 ([240e:428:9025:7fb5:e2ec:2bb4:b99:b9cc])
 by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
 id 4523A40E; Fri, 11 Dec 2026 23:17:18 +0800
X-QQ-mid: xmsmtpt1797002239tnzmd5ay8
Message-ID: <tencent_CAAA094404D3F3FC5DBD7785A5429242BA06@qq.com>
X-QQ-XMAILINFO: Od8VqZhFMB3NH8DzB9jNxYdhqr90NY+CKJoY28VLiaFiIlC0A0zJQYFehq5D2m
 BYzABKpyiCKcyub2DDZqCh777kXoRBHGaGShZUi5gMsqRw8UW1iAv6yJ+flhZOYRNry7ItBicgwZ
 m0xaZPXIfuL8ztyTEFUyY9p3XxnWrP542GYGEIQzzwI3VF1ce4O7qQjzYlUy554fdmHahHECwX2q
 amqXnUxwqLg9fkwZbH0x2QdJbe3UHQ3HY6YnlBIb/M8WpQ3dQ+Efl3LDNTsyIl2NCv4YJVkuwkOn
 gdw/osqix+KdvMiUIF2HuSDftBfWWNpseFf4O68aX+aupSFkDVNZ08NsHGmSK3oQEXt6hc2aSV7I
 HDou5XW78H7afrH9Euw+xs2M6J9QCVWu+RKSKc+Bb9znshBILp5QF02jiGeC5tUy06oUDKxoW2g5
 E/8lft285XKn/mNcV0eNUziLWrkbxst3Cf7CkB21XlhQzGLBJ1T7WS1SwErbjJpDCMdFxEVLTeOr
 0zCON7PcOuFWB8Upcii9Nw8S1ZEPz0mzyfSP6fWGwxh/ZGRmeleoOe0GV59H8i5vOUVuLlmj+9mp
 O+XWTOdfm4vjZHwFVj1g7HnpPlNciKrP435mhxmzW7SmEiA+9b3RUdJ18BVYMFTSnYe5SiXSymLy
 y4mbHEhmEzNF0dXhFi057a0MIlD7leaKmkfMpYCk/FTsPa2CBFZ0Oft/riIkg9aO68QZp4lLhDLN
 JMb8rkNUSHd2XokTqJOpwLEv7LNx+Clchbf1/1WVWoztKj3fb+JibDqPBP0Fiokgnu73TIcw0vAX
 Ng577ipuEzc//4pV40g18Te6nSS2+OdU75lk1wt7WcsZdUjlJWqBL+UDjO3kHIZSxRohTHik7DvW
 izCHht848/jZ72TewejXSHk7uVP/nR6Mp/izU/0UhuRSb1IfKuiYnVn7MPdx5a4RNU2a2GxYTqr5
 n4p0Uv5t5CS1rtfjopl6TJ4S6S/sJFEsdLkkm2CYaTV+YmDFmRQnDbjGfxURpAtSzxEQHv2bmEWx
 VSs468MQ==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Yitian Shao <fighters390@qq.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH v5 1/5] drm/i915/dp: Drop LSPCON check from
 intel_dp_has_gamut_metadata_dip()
Date: Fri, 11 Dec 2026 23:17:13 +0800
X-OQ-MSGID: <20261211151717.178036-2-fighters390@qq.com>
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

intel_dp_has_gamut_metadata_dip() returns false for LSPCON encoders, which
is not what the function is asking. The gamut metadata DIP exists regardless
of whether LSPCON is in use; LSPCON just writes it through
lspcon_write_infoframe().

The check only existed to keep intel_dp_add_properties() from attaching
HDR_OUTPUT_METADATA before intel_lspcon_detect_hdr_capability() has probed
the hardware. Move that check to intel_dp_add_properties() where the
attach decision is made.

Reviewed-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
Signed-off-by: Yitian Shao <fighters390@qq.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index afd4169..2736a78 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -6672,9 +6672,6 @@ intel_dp_has_gamut_metadata_dip(struct intel_encoder *encoder)
 	struct intel_display *display = to_intel_display(encoder);
 	enum port port = encoder->port;
 
-	if (intel_bios_encoder_is_lspcon(encoder->devdata))
-		return false;
-
 	if (DISPLAY_VER(display) >= 11)
 		return true;
 
@@ -6715,7 +6712,9 @@ intel_dp_add_properties(struct intel_dp *intel_dp, struct drm_connector *_connec
 		intel_attach_dp_colorspace_property(&connector->base);
 	}
 
-	if (intel_dp_has_gamut_metadata_dip(&dp_to_dig_port(intel_dp)->base))
+	/* LSPCON attaches the property itself in intel_dp_connector_register() */
+	if (!intel_bios_encoder_is_lspcon(dp_to_dig_port(intel_dp)->base.devdata) &&
+	    intel_dp_has_gamut_metadata_dip(&dp_to_dig_port(intel_dp)->base))
 		drm_connector_attach_hdr_output_metadata_property(&connector->base);
 
 	if (HAS_VRR(display))
-- 
2.53.0


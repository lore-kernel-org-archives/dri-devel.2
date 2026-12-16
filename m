Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E09606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:48:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=JOpMVPRF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A19F0112755;
	Wed, 16 Dec 2026 10:48:44 +0000 (UTC)
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com
 [162.62.57.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 39D2611274E;
 Wed, 16 Dec 2026 10:48:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797418113; bh=fHQFqWp6yFSnPzO++z3Pm25gUQ1SPXblnf4NyAC4uek=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=JOpMVPRFxYNhD3J/kLwJ5v04vpK3fwr1PmTP626VAUDSkYm0Q+tFuA6HYb5RFAJKW
 9RGuvC8QhB0NReI/3YDmW2cArIpyTzHYPEF95q4eRl674PvIzxY380IB5VWknAv0+Y
 NY/KJgDYrB/Ss+ksaFCbRpUoT7upBuaNUChQH/G4=
Received: from ThinkPad-T14 ([240e:428:9026:4875:3088:a20b:70cb:c5c6])
 by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
 id C1E06802; Wed, 16 Dec 2026 18:48:30 +0800
X-QQ-mid: xmsmtpt1797418112tf5nby7rd
Message-ID: <tencent_EFD9E5AED07BD3522CE9357DC5442EA2EA05@qq.com>
X-QQ-XMAILINFO: OE9RT5xy9hGHbMcx9NvTmQSylTPwcN1FhoeZpqjvJHaXngeHDsY+jxRT6pA8F9
 tbog8XePzBukq7uK3lrRvBYsjTDEL4ZVtLsXb8oI+x+nCYbGWzUffX+QuKhQXAKF427O4n4hqEOa
 w1xu4cwvN8awS+ssnGhi+KTIWPAVdfBrl4SP28K4Qm/G7pcuqipmd1ADV3TRGR/McQjKGEytMVSA
 rIRA0GH0tvCh5mzQktQvW1TQcthRt7VmZYGVu36WFFZGlUHF+zbxMMAFyDRXBH+qarbAxdLK1PAJ
 r7fedsEgcljApy9mWEszUf1a7fc93Pf1pCOlTZg2vi+stYnbAO1XU3lvhpdbjBgh42hzB6Ji6gFe
 7iLWfb+OOjME2u4ny4eAtLGOK0dseqC7RHGTpkOBZAxUKomAo7R5PEK+oDd40QBNm7kODsa/W6wQ
 0ue8OVy319j/xsd32jPUGVBOzZE8bJUIyarbN6DGkjzVMAbsqMdDPSMueZDe/dzkU0YQ3RSq1dxq
 KPIDmyLKWmVGaij48kJpVSxd2zK+2Ae7HgLRiTlPsnOIVRTGwAqUeyYZKFuWn3RWsUjpybcMRpYQ
 dm1TLNv/xXSFTOGsvQLcj4UFli58gJTa37cqjIR6VL9LN/OlViBhHeigz82PD2tFIECamzJx1lcr
 LF6yQn2VR7f3bDCq7D5TUQyOg/76iGN87OwaIyiw48eWDdTujxxQ8h4xPNGSOvu24Vh5DtLahZG0
 QZZEl7xBRxeWJixYTGYwZfe90kv2GnpHWIzazZSghT9dUy9pyWJqKMMoHNAR9WGdlCISJ2/+ld/D
 AlakSeQK+sWsEkfJpa5vI8qwl9tR7iOBm9BZ8E57lqFV4nISi6kuCHTuEaPDxFQnhE9HPMpLx4Xd
 Ttf5WjIpwKOa13rgTcVrU76L/XF8pPc1o6HtA9bgNvkm9PM6iyI8QIEUvP/HPc9CSYORY5HO44EY
 KWyjTBfrzfipFUVPnluvK65Icd9XWp00vV6hFVyJJMTZh1MXAwxe3feKPi2pWMyxnQDxfBT99EH/
 3UJqzmarvNG3Sb8h06HxI6AFiSQ9s=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Yitian Shao <fighters390@qq.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH v8 3/5] drm/i915/display: Check gamut metadata DIP support in
 LSPCON HDR detection
Date: Wed, 16 Dec 2026 18:48:27 +0800
X-OQ-MSGID: <20261216104830.68620-3-fighters390@qq.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <tencent_6D02E7B9E38ED8BBD6722DC930DDCD242605@qq.com>
References: <tencent_6D02E7B9E38ED8BBD6722DC930DDCD242605@qq.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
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
index a612245..47c0ded 100644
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
 	ret = drm_dp_dpcd_read_byte(&intel_dp->aux, get_hdr_status_reg(lspcon), &hdr_caps);
 	if (ret < 0) {
 		drm_dbg_kms(display->drm, "HDR capability detection failed (%pe)\n",
-- 
2.53.0


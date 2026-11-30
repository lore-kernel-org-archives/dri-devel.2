Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F213606A69F
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SmbQ1YBx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MNxFCp1J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F28C710ECE3;
	Mon, 30 Nov 2026 09:50:38 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 26E0110EE13
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:50:27 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU9V2PI3018028
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:50:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Q7TbX6WeP8tQ20YVpzE7apOUBbqxuI3aw/CRfLAiQVQ=; b=SmbQ1YBxbSXs/2Id
 KXk6UMaNa0ayJoU+l2U13jccX5ER3DOuhd6i0Y8FlP3phxCmdK7jOIvwa9wVQQ59
 0XX6q6u83vihGmylJ1MMUzvARaJFR0xE/zCSbkIw1bOt0XyEHfXamC/BTN23Fc+O
 KRnbnd58nb9PbiOitforHOR1w91xB96JUeMQ63mEu6ZZmAdI2D2B23QtT7Nj5niG
 oSt5vk95gIrtYIFgl8pxWR7Uy5i3GjcQ7r7vAFHO/Gk4xJaRefUBLWte/8TULMVI
 KuOdMV8m3Nf6zNQTZgoJ1EMCSQSZNMqkooqe5cciT6P0RStpNqPoINdLQS3H7PVY
 XCGVLA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qph1vc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:50:26 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-386177b0516so1017603eec.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 01:50:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796032225; x=1796637025;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Q7TbX6WeP8tQ20YVpzE7apOUBbqxuI3aw/CRfLAiQVQ=;
 b=MNxFCp1Jcnfnz5UBUPGgibH1YGM4/q9g+QmEPYC7UIHx0+Vqsymov6xFgNp+LBoYhu
 XAA9tu5tNaC+mUxKV/Oea+u1yCDYRguk4JjeyPLJZOkjHgFwwSIA3L7v74AXTKyejxsy
 tPSDPO69PFZWH6r99rkni1F5OuVVNA512tkTPMSvZI6+iTXAfLDblT4yc0TyJBlmvwG7
 dlKSCMxem4FCBf33uB6iwp7nCEDh3jJr9IQzTIS4b44uOtLXdBQ7/1u7kqopm8e6qiH+
 ZyHwBXz/N5m8zgfrCKqRCLDAkdUcTL4M9omx2jxQb5Wwd1t3SZbYc8EKhAebjg4phnvW
 AwrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796032225; x=1796637025;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Q7TbX6WeP8tQ20YVpzE7apOUBbqxuI3aw/CRfLAiQVQ=;
 b=cfR31ZxcSnepT4fggXCwuN9I4Vpa7leOo++xTcwc6ZU/uyreICLmVZZSpq6LFmJXBA
 fO4GVMlN6U8sD9yDF/obpy4w0RBQpNlMXkqsjhwI+xjXtQNlVS6z5PhWKN/v0Z83bTMV
 OWHMG4HcYq9hJzJo1HktQYcICLVRcx0cxeCDretqhYNRcISsWrepBybbozsLiwfZmQAW
 QXp6kXEzt4HgR+F8rGolWUiVxxWR09nq5GWAesnuOtQykIb3s/ev0aUrIS+AF2AHtiWg
 qqFQF2nm+eY7cGU/WBM9uwe4fRZ1qDCCyn5A46mrzV71U05qDu9cPt0zA/zNhnRV2ycw
 63VQ==
X-Gm-Message-State: APuU4Z+lXNsTuf68NzPtqT7eIuPUKslz5LGnHqHX/NKt190vlzUBvNyK
 kBjOVG68zeMvNJx+2DfsRZZA1Hw8rd07uNYzcSeqnX7j8z/NFCNKUihpxc3Zy2TYc3DGsOD5swf
 SwBPqkC/JfWeKqVRscjb6SuO+A0oYmNLsl1wwkVX6I0CKioSg6U0nGJ+TAbBy+8g45PDZccg=
X-Gm-Gg: AZFdTZfPa0iRCRHO6XnmrDDCjFK4smlpI0+nUc3PoQL+1bcl9+ruvM4dESKR3AHXlS0
 p9oRO+SpWvWLpy2aYGCgvlO0xpjKLz5sfEAbi9ge8Q60kZoXttWdJAA2xPFHpk70m1/Ty/p6wj3
 9VvX+m0aEwB4H7tplGmR1/gkHSGhWAF4jLUROKwVLPoJxSn75E26Z4Eb5nc+d4fu81UXwyXbe8n
 pwZtyspgVTxxfquwwOa9PtNCwyMaROcpQ7ZoT4CNrWaeOWYaVlqSSHmoeIhldlrUHAXaLH/dzY9
 QPIcrHr2GkT1iuE3cbLiQX9k16OjZfm+kty8tsdaszoKDLCedN5Fv3ytd+y3fIKH74vO5p/Tqb4
 FUa3w2dDnUuvbER2tdUWUlwBgwNV8TsX4Q9lZEQgEMRmBLaCYS+/Vs/eKDN2Nnq1es70+1578Pc
 4=
X-Received: by 2002:a05:7300:108:b0:375:50d9:474e with SMTP id
 5a478bee46e88-3856c0d0bb4mr41137660eec.4.1796032224845; 
 Mon, 30 Nov 2026 01:50:24 -0800 (PST)
X-Received: by 2002:a05:7300:108:b0:375:50d9:474e with SMTP id
 5a478bee46e88-3856c0d0bb4mr41137626eec.4.1796032224200; 
 Mon, 30 Nov 2026 01:50:24 -0800 (PST)
Received: from hu-mdsor-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386ffc4ab65sm14178462eec.22.2026.11.30.01.50.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 01:50:23 -0800 (PST)
Date: Mon, 30 Nov 2026 15:20:18 +0530
From: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v19 2/2] drm/bridge: Add Lontium LT9611C(EX/UXD) MIPI DSI
 to HDMI driver
Message-ID: <aw1G2oewMGI1LULy@hu-mdsor-hyd.qualcomm.com>
References: <20261123-lt9611c-v7-v19-0-1fbe2b7b5211@oss.qualcomm.com>
 <20261123-lt9611c-v7-v19-2-1fbe2b7b5211@oss.qualcomm.com>
 <sashiko-outbox-228772@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-228772@kernel.org>
X-Proofpoint-ORIG-GUID: 55wJC61r2v2cDMHEUd0v7kHOf9oxHdXZ
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d46e2 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=8nJEP1OIZ-IA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=Kz8-B0t5AAAA:8
 a=hGUCUOqC1-pgpJALGjwA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=GvGzcOZaWPEFPQC_NcjD:22 a=RuZk68QooNbwfxovefhk:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXwFHsCvARnR6d
 4hqA3xL3Fmm1HhxjOI6jt0X/IloQRXh729lDsN/uh/01eYrdytjhu62uGfsfkWDcESiNhYAk9t0
 rYPH03GPjAs7mOsIibBgiyxcM8puzhg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXwXWNpQcVn/eR
 Bz2cpVzhtFf4Bx4dHVr5JbATfqdQasVfJ8Uh2+ifk59LdrNqLs+iD4S6chnhn4HCfShYPn77/k6
 4l8fsffvoDKYiBBQVTFV2NiKGgupliD77PP+qjZzVms5uaQbLWU91NnaPGDsGG4ICX0mhNpMR0W
 D1oCCiOlkbpXwyZrhmM8nu9V7cd8qyFO+soODK02ctqQNofGEYWByadxr2XMgs5sqelf1xMFW6A
 KmsiG8tTNcAURj5cmguRqyYvtem9yuGByRRXLxn80VtDEeDK2WK4mn4uCHnu6Wg1sNa2mGl3B3X
 sovLQw4ETP+j00HuFTtumCZ2SADwR4AP2DaRE8EWS5TZYol0uH1TtaMR+3S9wj45zWYEVAv8ccW
 sv+6SQHSOGcBT6aIKmKLg2Gy3zIQAPFBDisZkwyeRoqx9RfW7TuuEr7RW6EfIwJw6P70dTQb6L6
 Gs50KgePWOxsi8BsN/g==
X-Proofpoint-GUID: 55wJC61r2v2cDMHEUd0v7kHOf9oxHdXZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 23, 2026 at 06:38:37AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 8 potential
> issues to consider:
> - [Medium] drm/bridge: missing bridge.supported_hdmi_ver init in
>   lt9611c_probe()
The supported_hdmi_ver field is introduced by cc6d8b2f87b9 ("drm/display: bridge_connector: Convert to drmm_connector_hdmi_init()") which is currently in drm-misc-next but not yet in a stable base that this series can depend on. Once that commit lands in a mutually agreed base tree, we'll add the supported_hdmi_ver initialization in a follow-up.
> - [Medium] drm/bridge: missing empty-firmware check in
>   lt9611c_firmware_upgrade()
Will be solved in v20
> - [Medium] drm/bridge: lt9611c: unlinked PM suspend/resume loses bridge
>   and HPD state
Will be solved in v20
> - [Low] drm/bridge: unlocked reset recovery in lt9611c_bridge_suspend()
Will be fixed in v20
> - [Low] drm/bridge: u8 packet index overflow in lt9611c_get_edid_block()
Will be fixed in v20
> - [Low] drm/bridge: missing static qualifier on lt9611c_bridge_pm_ops
Will be fixed in v20
> - [Low] drm/bridge: dev_err_probe() used in runtime sysfs firmware
>   upgrade path
Will be fixed in v20
> - [Low] drm/bridge: unused write-only hdmi_connected field in struct
>   lt9611c
Will be fixed in v20
> --
> 
> commit e4dc76d7da66404497a0938b0ca6f5f1ea01fe2d
> Author: Sunyun Yang <syyang@lontium.com>
> 
> drm/bridge: Add Lontium LT9611C(EX/UXD) MIPI DSI to HDMI driver
> 
> This commit adds a DRM bridge driver for the Lontium LT9611C, LT9611EX,
> and LT9611UXD MIPI DSI to HDMI bridge chips, supporting EDID reading, HPD
> handling, I2S HDMI audio, dual-DSI mode, and sysfs firmware upgrades.
> 
> > diff --git a/drivers/gpu/drm/bridge/lontium-lt9611c.c b/drivers/gpu/drm/bridge/lontium-lt9611c.c
> > new file mode 100644
> > index 0000000000000..e7c579cd80d5a
> > --- /dev/null
> > +++ b/drivers/gpu/drm/bridge/lontium-lt9611c.c
> > @@ -0,0 +1,1406 @@
> 
> [ ... ]
> 
> > +struct lt9611c {
> > +	struct device *dev;
> > +	struct i2c_client *client;
> > +	struct drm_bridge bridge;
> > +	struct regmap *regmap;
> > +	struct mutex mcu_lock;
> > +	struct work_struct work;
> > +	struct gpio_desc *reset_gpio;
> > +	struct regulator_bulk_data supplies[2];
> > +	int fw_version;
> > +	const struct lt9611c_chip_data *cdata;
> > +	bool hdmi_connected;
> > +	bool dual_dsi;
> > +};
> 
> [Severity: Low]
> This isn't a bug, but hdmi_connected is only ever written in
> lt9611c_detect_hpd() and never read.
> 
> [ ... ]
> 
> > +static int lt9611c_upgrade_result(struct lt9611c *lt9611c, u8 fw_crc)
> > +{
> > +	struct device *dev = lt9611c->dev;
> > +	unsigned int crc_result;
> > +	int ret;
> > +
> > +	regmap_write(lt9611c->regmap, LT9611C_MCU_HALT, LT9611C_MCU_HALT_ENABLE);
> > +	ret = regmap_read(lt9611c->regmap, LT9611C_FLASH_CRC, &crc_result);
> > +	if (ret)
> > +		return dev_err_probe(dev, ret, "failed to read firmware crc\n");
> > +
> > +	if (crc_result != fw_crc) {
> > +		dev_err(dev, "lt9611c fw upgrade failed, expected crc=0x%02x, read crc=0x%02x\n",
> > +			fw_crc, crc_result);
> > +		return -EIO;
> > +	}
> > +
> > +	dev_info(dev, "lt9611c firmware upgrade success, crc=0x%02x\n", crc_result);
> > +	return 0;
> > +}
> > +
> > +static int lt9611c_firmware_upgrade(struct lt9611c *lt9611c)
> > +{
> > +	struct device *dev = lt9611c->dev;
> > +	const struct firmware *fw;
> > +	const size_t total_size = FW_SIZE - 1;
> > +	u8 fw_crc;
> > +	int ret;
> > +
> > +	ret = request_firmware(&fw, FW_FILE, dev);
> > +	if (ret)
> > +		return dev_err_probe(dev, ret, "failed to load '%s'\n", FW_FILE);
> 
> [Severity: Low]
> Should lt9611c_firmware_upgrade() and lt9611c_upgrade_result() use
> dev_err() instead of dev_err_probe()?  Both functions are also called at
> runtime from the sysfs firmware_store() handler.
> 
> > +	if (fw->size > total_size) {
> > +		dev_err(dev, "firmware too large (%zu > %zu)\n", fw->size, total_size);
> > +		ret = -EINVAL;
> > +		goto out_release_fw;
> > +	}
> 
> [Severity: Medium]
> What happens if request_firmware() loads an empty (0-byte) firmware file?
> 
> Because fw->size == 0 is not rejected here, lt9611c_block_erase() erases
> both flash blocks to 0xff, lt9611c_write_data() computes npages = 0 and
> writes nothing, and lt9611c_write_crc() programs the CRC of 65535 bytes of
> 0xff at 0xffff.  lt9611c_upgrade_result() then sees a matching CRC and
> reports a successful upgrade with the SPI flash completely erased.
> 
> [ ... ]
> 
> > +static int lt9611c_get_edid_block(void *data, u8 *buf,
> > +				  unsigned int block, size_t len)
> > +{
> > +	struct lt9611c *lt9611c = data;
> > +	struct device *dev = lt9611c->dev;
> > +	u8 edid_raw[LT9611C_CMD_Y0_SIZE + LT9611C_EDID_BUF_SIZE];
> > +	u8 y0;
> > +	int ret, i, offset = 0;
> > +	struct lt9611c_cmd cmd = {
> > +		.hdr = { LT9611C_FUNC_READ, LT9611C_TYPE_HDMI, 0x33, LT9611C_CMD_SEP },
> > +	};
> > +	struct lt9611c_rsp rsp = {
> > +		.data = edid_raw,
> > +		.data_len = LT9611C_CMD_Y0_SIZE + LT9611C_EDID_BUF_SIZE,
> > +	};
> > +
> > +	if (len != 128)
> > +		return -EINVAL;
> > +	guard(mutex)(&lt9611c->mcu_lock);
> > +
> > +	for (i = 0; i < 4; i++) {
> > +		y0 = block * 4 + i;
> > +		cmd.data = &y0;
> > +		cmd.data_len = 1;
> > +		ret = lt9611c_read_write_flow(lt9611c, &cmd, &rsp);
> 
> [Severity: Low]
> Can y0 overflow when block >= 64?  An EDID can have up to 256 blocks, so
> block * 4 + i wraps around in u8 and reads packet (block % 64) * 4 + i
> instead of returning -EINVAL.
> 
> [ ... ]
> 
> > +	lt9611c->bridge.of_node = client->dev.of_node;
> > +	lt9611c->bridge.ops = DRM_BRIDGE_OP_DETECT |
> > +			DRM_BRIDGE_OP_EDID |
> > +			DRM_BRIDGE_OP_HPD |
> > +			DRM_BRIDGE_OP_HDMI |
> > +			DRM_BRIDGE_OP_HDMI_AUDIO;
> > +	lt9611c->bridge.type = DRM_MODE_CONNECTOR_HDMIA;
> > +
> > +	lt9611c->bridge.vendor = "Lontium";
> > +	lt9611c->bridge.product = "LT9611C";
> > +
> > +	lt9611c->bridge.hdmi_audio_dev = dev;
> > +	lt9611c->bridge.hdmi_audio_max_i2s_playback_channels = 8;
> > +	lt9611c->bridge.hdmi_audio_dai_port = 2;
> > +
> > +	drm_bridge_add(&lt9611c->bridge);
> 
> [Severity: Medium]
> Should lt9611c_probe() initialize lt9611c->bridge.supported_hdmi_ver before
> calling drm_bridge_add()?
> 
> Because DRM_BRIDGE_OP_HDMI is set while supported_hdmi_ver is left at
> HDMI_VERSION_UNKNOWN, drm_bridge_add() triggers DRM_WARN("HDMI bridge
> misses supported HDMI version\n") on every probe, and
> drmm_connector_hdmi_init() leaves connector->hdmi.max_tmds_char_rate at 0
> and skips the HDMI 2.0 scrambler callback check for CHIP_LT9611UXD.
> 
> [ ... ]
> 
> > +static int lt9611c_bridge_suspend(struct device *dev)
> > +{
> > +	struct lt9611c *lt9611c = dev_get_drvdata(dev);
> > +	int ret;
> > +
> > +	disable_irq(lt9611c->client->irq);
> > +	cancel_work_sync(&lt9611c->work);
> > +
> > +	mutex_lock(&lt9611c->mcu_lock);
> > +	gpiod_set_value_cansleep(lt9611c->reset_gpio, 1);
> > +	ret = regulator_bulk_disable(ARRAY_SIZE(lt9611c->supplies), lt9611c->supplies);
> > +	mutex_unlock(&lt9611c->mcu_lock);
> > +
> > +	if (ret) {
> > +		dev_err(lt9611c->dev, "regulator bulk disable failed\n");
> > +		gpiod_set_value_cansleep(lt9611c->reset_gpio, 0);
> > +		msleep(400);
> > +		enable_irq(lt9611c->client->irq);
> > +		return ret;
> > +	}
> 
> [Severity: Low]
> If regulator_bulk_disable() fails here, does dropping mcu_lock before
> deasserting reset_gpio and waiting 400 ms allow concurrent mcu_lock holders
> to talk to the MCU while it is still held in reset or booting?
> 
> > +
> > +	return 0;
> > +}
> > +
> > +static int lt9611c_bridge_resume(struct device *dev)
> > +{
> > +	struct lt9611c *lt9611c = dev_get_drvdata(dev);
> > +	int ret;
> > +
> > +	ret = regulator_bulk_enable(ARRAY_SIZE(lt9611c->supplies), lt9611c->supplies);
> > +	if (ret) {
> > +		dev_err(lt9611c->dev, "regulator bulk enable failed\n");
> > +		return ret;
> > +	}
> > +
> > +	mutex_lock(&lt9611c->mcu_lock);
> > +	lt9611c_reset(lt9611c);
> > +	mutex_unlock(&lt9611c->mcu_lock);
> > +
> > +	enable_irq(lt9611c->client->irq);
> > +	return 0;
> > +}
> 
> [Severity: Medium]
> As reported by Dmitry Baryshkov on v7 [1], can system suspend and resume
> miss hotplug events or lose the programmed bridge state?
> 
> During suspend and resume, the falling-edge client->irq is disabled across
> power-off and the 400 ms lt9611c_reset() delay, and drm_bridge_hpd_disable()
> clears bridge->hpd_cb until drm_kms_helper_poll_enable() runs, so cable
> changes while powered off are never reported unless HPD status is re-read
> after resume.  In addition, because cyclic OF graph links between the DSI
> host and lt9611c are relaxed to DL_FLAG_SYNC_STATE_ONLY and no device link
> orders lt9611c before the DRM device on dpm_list, DRM drivers that call
> drm_mode_config_helper_resume() from their .resume callback can run
> lt9611c_bridge_atomic_enable() while lt9611c is still powered down, after
> which lt9611c_bridge_resume() resets the chip and wipes the video timing,
> dual-DSI, and infoframe state.
> 
> > +
> > +DEFINE_SIMPLE_DEV_PM_OPS(lt9611c_bridge_pm_ops,
> > +			 lt9611c_bridge_suspend, lt9611c_bridge_resume);
> 
> [Severity: Low]
> Should DEFINE_SIMPLE_DEV_PM_OPS() be prefixed with static so
> lt9611c_bridge_pm_ops is not exported with external linkage?
> 
> [1] https://lore.kernel.org/r/4t3bar2svwex4wojumql2t66ivtj6bsxnt7pgmygnc7og4zquh@fs7wdd4k4cjp
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261123-lt9611c-v7-v19-0-1fbe2b7b5211@oss.qualcomm.com?part=2

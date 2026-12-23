Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29EA1606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 17:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8P+iV8y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C21610E034;
	Wed, 23 Dec 2026 17:33:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A3C6B10E034
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 17:33:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7899843910;
 Wed, 23 Dec 2026 17:33:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 203B01F000D9;
 Wed, 23 Dec 2026 17:33:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798047216;
 bh=/J/hpDCGZrApmX1cNkV8RvYJjlZx6SFq086JoXHzUFk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Z8P+iV8yvIpAWSEsnSULdqXuf05+0xzjZ8eqg1cOm0XD+iGz8dvFBwn0w7f4r6aa4
 NnOE1pdR6+qU6sGSLVysj1tKwnDMtFwocTeqtKtTke5Bt1nJJ5SuhmLu6RuCUMk3EZ
 iW7EAPSzHVm4zR4kuV9HNTxph+/Qz6W/lX2LsSXQUWN6FjrC1s4Coa27iE8b0yDyW9
 eKoq4qsmjgPQv73EJMW3+zuhvDD3tNC678SbkrQkIhcjbhhwm15LgFxaTA4zVrdGAw
 2zV7e9gmCPRxkEHgAPopk9pnA/Yagfp9HwaLC0L5d/jjI/SWE2avpmColH8jr9tybs
 JF65N9855tHoA==
Message-ID: <sashiko-outbox-286495@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 2/2] drm/bridge: Add Lontium LT9611C(EX/UXD) MIPI
 DSI to HDMI driver
To: mohit.dsor@oss.qualcomm.com
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-lt9611c-v7-v21-2-b0af163803fd@oss.qualcomm.com>
References: <20261223-lt9611c-v7-v21-0-b0af163803fd@oss.qualcomm.com>
 <20261223-lt9611c-v7-v21-2-b0af163803fd@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 17:33:35 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 19 potential
issues to consider:
- [High] drm/bridge: lt9611c: missing select FW_UPLOAD breaks probe when
  disabled
- [High] drm/bridge: lt9611c tears down bridge and power before
  devm_mipi_dsi_detach()
- [High] drm/bridge: lt9611c inverts reset-gpios polarity relative to DT
  binding
- [High] drm/bridge: lt9611c: missing Y0 echo byte breaks
  lt9611c_detect_hpd()
- [Medium] drm/bridge: lt9611c: hardcoded fw_upload name breaks
  multi-instance probe
- [Medium] drm/bridge: lt9611c: unset supported_hdmi_ver and missing
  HDMI 2.0 scrambler
- [Medium] drm/bridge: lt9611c: DT parsing disagrees with
  lontium,lt9611.yaml binding
- [Medium] drm/bridge: lt9611c: OF node leak on error paths in
  lt9611c_probe()
- [Medium] drm/bridge: lt9611c_read_write_flow() ignores I2C errors and
  response header
- [Medium] drm/bridge: read_flash_reg_status() ignores setup write
  errors while polling
- [Medium] drm/bridge: lt9611c_fw_upload_prepare() drops early fw_cancel
  requests
- [Medium] drm/bridge: lt9611c_bridge_suspend() races with firmware
  upload work
- [Medium] drm/bridge: lt9611c flash write causes excessive I2C reads
  and 50 ms polls
- [Medium] drm/bridge: lt9611c overrides DT IRQ trigger and misses
  latched HPD IRQs
- [Medium] drm/bridge: lt9611c firmware upload reset drops display state
  and wr_disable
- [Medium] drm/bridge: lt9611c: unlinked PM suspend/resume drops HPD and
  bridge state
- [Medium] drm/bridge: lt9611c: lt9611c_detect_hpd() reports
  disconnected on read error
- [Low] drm/bridge: lt9611c: duplicated flash programming and CRC logic
- [Low] drm/bridge: lt9611c_video_setup() truncates refresh rate above
  255 Hz to u8
--

commit 38feb8b8fde4cca9e66406c7e2c2d46cdbdc6710
Author: Sunyun Yang <syyang@lontium.com>

drm/bridge: Add Lontium LT9611C(EX/UXD) MIPI DSI to HDMI driver

This commit adds a DRM bridge driver for the Lontium LT9611C, LT9611EX,
and LT9611UXD I2C-controlled MIPI DSI to HDMI bridges, including MCU
command handling, HPD and EDID support, HDMI audio, and SPI flash
firmware upgrades.

> diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/Kcon=
fig
> index c7da6b02d7b6b..0a66831fb4827 100644
> --- a/drivers/gpu/drm/bridge/Kconfig
> +++ b/drivers/gpu/drm/bridge/Kconfig
> @@ -177,6 +177,23 @@ config DRM_LONTIUM_LT9611
>  	  HDMI signals
>  	  Please say Y if you have such hardware.
> =20
> +config DRM_LONTIUM_LT9611C
> +	tristate "Lontium LT9611C DSI/HDMI bridge"
> +	select SND_SOC_HDMI_CODEC if SND_SOC
> +	depends on OF && I2C
> +	select CRC8
> +	select FW_LOADER

[Severity: High]
Should DRM_LONTIUM_LT9611C also select FW_UPLOAD?

FW_LOADER does not select FW_UPLOAD, which defaults to n.  When
CONFIG_FW_UPLOAD is disabled, firmware_upload_register() compiles to an
inline stub returning ERR_PTR(-EINVAL), so lt9611c_probe() unconditionally
fails and tears down the bridge.  Either select FW_UPLOAD here or guard
the sysfs upload registration with IS_ENABLED(CONFIG_FW_UPLOAD).

> diff --git a/drivers/gpu/drm/bridge/lontium-lt9611c.c b/drivers/gpu/drm/b=
ridge/lontium-lt9611c.c
> new file mode 100644
> index 0000000000000..7d4b8a7bf2b1a
> --- /dev/null
> +++ b/drivers/gpu/drm/bridge/lontium-lt9611c.c

[ ... ]

> +static int lt9611c_read_write_flow(struct lt9611c *lt9611c,
> +				   const struct lt9611c_cmd *cmd,
> +				   struct lt9611c_rsp *rsp)
> +{
> +	int ret;
> +	unsigned int i;
> +	unsigned int temp;
> +	unsigned int max_params =3D LT9611C_MCU_CMD_BUF_END - LT9611C_MCU_CMD_B=
UF + 1;
> +
> +	regmap_write(lt9611c->regmap, LT9611C_MCU_TRIG, LT9611C_MCU_TRIG_REQUES=
T);
> +
> +	ret =3D regmap_read_poll_timeout(lt9611c->regmap, LT9611C_MCU_STATUS, t=
emp,
> +				       temp =3D=3D LT9611C_MCU_STATUS_READY, 1000, 200 * 1000);
> +	if (ret)
> +		return -ETIMEDOUT;
> +
> +	ret =3D regmap_bulk_write(lt9611c->regmap, LT9611C_MCU_CMD_BUF, &cmd->h=
dr,
> +				LT9611C_CMD_HDR_SIZE);
> +	if (ret)
> +		return ret;
> +
> +	for (i =3D 0; cmd->data && i < cmd->data_len &&
> +	     (LT9611C_CMD_HDR_SIZE + i) < max_params; i++)
> +		regmap_write(lt9611c->regmap,
> +			     LT9611C_MCU_CMD_BUF + LT9611C_CMD_HDR_SIZE + i, cmd->data[i]);
> +
> +	regmap_write(lt9611c->regmap, LT9611C_MCU_TRIG, LT9611C_MCU_TRIG_EXECUT=
E);
> +
> +	ret =3D regmap_read_poll_timeout(lt9611c->regmap, LT9611C_MCU_STATUS, t=
emp,
> +				       temp =3D=3D LT9611C_MCU_STATUS_DONE, 1000, 200 * 1000);
> +	if (ret)
> +		return -ETIMEDOUT;
> +
> +	ret =3D regmap_bulk_read(lt9611c->regmap, LT9611C_MCU_RSP_BUF,
> +			       &rsp->hdr, LT9611C_CMD_HDR_SIZE);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Should lt9611c_read_write_flow() check the regmap_write() return values
and validate rsp->hdr?

If a payload regmap_write() fails on an I2C error, the loop ignores it
and still writes LT9611C_MCU_TRIG_EXECUTE, causing the MCU to execute a
partially written command buffer.  The regmap_read_poll_timeout() checks
also overwrite underlying I2C errors with -ETIMEDOUT, payloads exceeding
max_params are silently truncated instead of returning -EINVAL, and
rsp->hdr is read without verifying LT9611C_FUNC_ACK (or the echoed Y0
byte in lt9611c_get_edid_block()), so rejected or stale MCU responses are
treated as success.

[ ... ]

> +static unsigned int read_flash_reg_status(struct lt9611c *lt9611c)
> +{
> +	const struct reg_sequence seq_write[] =3D {
> +		REG_SEQ0(LT9611C_FLASH_FIFO_CTRL, LT9611C_FLASH_FIFO_RST),
> +		REG_SEQ0(LT9611C_FLASH_FIFO_CTRL, LT9611C_FLASH_FIFO_RUN),
> +		REG_SEQ0(LT9611C_FLASH_CTRL, LT9611C_FLASH_CTRL_RD_STS),
> +		REG_SEQ0(LT9611C_FLASH_MODE, LT9611C_FLASH_MODE_RD_STS),
> +		REG_SEQ0(LT9611C_FLASH_CMD, LT9611C_FLASH_CMD_ERASE_SET),
> +		REG_SEQ0(LT9611C_FLASH_CMD, LT9611C_FLASH_CMD_ERASE_GO),
> +		REG_SEQ0(LT9611C_FLASH_CS, LT9611C_FLASH_CS_ACTIVE),
> +	};
> +	unsigned int status;
> +	int ret;
> +
> +	regmap_multi_reg_write(lt9611c->regmap, seq_write, ARRAY_SIZE(seq_write=
));
> +	ret =3D regmap_read(lt9611c->regmap, LT9611C_FLASH_STATUS, &status);
> +	if (ret)
> +		return 0xff;
> +
> +	return status;
> +}

[Severity: Medium]
Can an unchecked regmap_multi_reg_write() failure here cause callers to
mistake a stale LT9611C_FLASH_STATUS value for flash completion?

If the SPI read-status setup fails over I2C and the subsequent read
returns a stale 0x00, read_poll_timeout() sees bit 0 clear and proceeds
to the next erase or program step while the flash is still busy, risking
flash corruption.  Checking regmap_multi_reg_write() and returning 0xff
on failure avoids this.

[ ... ]

> +	for (unsigned int num =3D 0; num < npages; num++) {
> +		lt9611c_data_to_sram(lt9611c);
> +
> +		for (unsigned int i =3D 0; i < LT_PAGE_SIZE; i++) {
> +			size_t index =3D num * LT_PAGE_SIZE + i;
> +			u8 value =3D (index < size) ? data[index] : 0xff;
> +
> +			ret =3D regmap_write(lt9611c->regmap, LT9611C_FLASH_DATA, value);
> +			if (ret < 0) {
> +				dev_err(dev, "write error at page %u, index %u\n", num, i);
> +				return ret;
> +			}
> +		}
> +
> +		lt9611c_wr_enable(lt9611c);
> +		lt9611c_sram_to_flash(lt9611c, addr);
> +
> +		ret =3D read_poll_timeout(read_flash_reg_status, flash_status,
> +					!(flash_status & 0x01),
> +					50 * USEC_PER_MSEC, 2500 * USEC_PER_MSEC,
> +					false, lt9611c);

[Severity: Medium]
As reported by Dmitry Baryshkov on v8 [1], can the flash programming path
avoid single-byte regmap_write() loops and the 50 ms per-page poll?

Because lt9611c_regmap_config uses paged ranges with REGCACHE_NONE,
_regmap_select_page() issues an I2C read of selector_reg 0xff before
every ranged regmap_write().  Writing 64 KB byte-by-byte in both
lt9611c_write_data() and lt9611c_fw_upload_write() therefore generates up
to 131,072 I2C transfers instead of using regmap_noinc_write() (as in
lontium-lt9611uxc.c), and polling each 256-byte page with a 50 ms
interval adds ~12.8 seconds of sleep latency while holding mcu_lock
across all DRM and suspend callers.  Similarly, lt9611c_read_write_flow()
writes payload bytes one by one instead of using regmap_bulk_write().

[ ... ]

> +static void lt9611c_reset(struct lt9611c *lt9611c)
> +{
> +	gpiod_set_value_cansleep(lt9611c->reset_gpio, 1);
> +	usleep_range(10000, 12000);
> +
> +	gpiod_set_value_cansleep(lt9611c->reset_gpio, 0);
> +	msleep(400);
> +}

[Severity: High]
Does lt9611c_reset() invert the reset-gpios polarity defined by the
lontium,lt9611.yaml binding?

Documentation/devicetree/bindings/display/bridge/lontium,lt9611.yaml
describes reset-gpios as active-high (and uses GPIO_ACTIVE_HIGH in its
example), and both sibling drivers (lontium-lt9611.c and
lontium-lt9611uxc.c) leave reset_gpio at logical 1 during normal
operation.  Leaving reset_gpio at logical 0 here holds the chip in reset
on any Device Tree conforming to the binding, causing
lt9611c_read_chipid() to fail during probe, while
lt9611c_bridge_suspend() drives it to 1 during suspend.

[ ... ]

> +static enum drm_connector_status lt9611c_detect_hpd(struct lt9611c *lt96=
11c,
> +						    unsigned int msleep_ms)
> +{
> +	static const u8 hpd_data[] =3D { 0x00 };
> +	struct lt9611c_cmd cmd =3D {
> +		.hdr =3D { LT9611C_FUNC_READ, LT9611C_TYPE_HDMI, 0x31, LT9611C_CMD_SEP=
 },
> +		.data =3D hpd_data,
> +		.data_len =3D 1,
> +	};
> +	u8 hpd_status;
> +	struct lt9611c_rsp rsp =3D { .data =3D &hpd_status, .data_len =3D 1 };
> +	bool connected =3D false;
> +	int ret;
> +
> +	if (msleep_ms)
> +		msleep(msleep_ms);
> +
> +	guard(mutex)(&lt9611c->mcu_lock);
> +
> +	ret =3D lt9611c_read_write_flow(lt9611c, &cmd, &rsp);
> +	if (ret)
> +		dev_err(lt9611c->dev, "failed to read HPD status (err=3D%d)\n", ret);
> +	else
> +		connected =3D (hpd_status =3D=3D 0x02);
> +
> +	return connected ? connector_status_connected : connector_status_discon=
nected;
> +}

[Severity: High]
Does lt9611c_detect_hpd() read the echoed Y0 byte instead of the HPD
status byte?

LT9611C_FUNC_READ commands with a 1-byte parameter prefix the response
payload with LT9611C_CMD_Y0_SIZE (as handled in
lt9611c_get_edid_block()).  Reading only 1 byte into hpd_status captures
the echoed 0x00 parameter rather than the status byte, so connected
always evaluates to false and HDMI detection always reports disconnected.

[Severity: Medium]
As reported by Dmitry Baryshkov on v7 [2], should lt9611c_detect_hpd()
return connector_status_unknown when lt9611c_read_write_flow() fails?

Falling through to connector_status_disconnected misreports a transient
I2C error or MCU timeout as a physical cable unplug, which can cause DRM
and userspace to clear the EDID and tear down an active display.

[ ... ]

> +	timing_data.vback_porch =3D cpu_to_be16(mode->vtotal - mode->vsync_end);
> +	timing_data.framerate   =3D drm_mode_vrefresh(mode);
> +	timing_data.vic         =3D drm_match_cea_mode(mode);

[Severity: Low]
Can drm_mode_vrefresh(mode) exceed U8_MAX and silently truncate when
assigned to timing_data.framerate?

lt9611c_hdmi_tmds_char_rate_valid() only bounds the TMDS rate, so high
refresh-rate modes above 255 Hz (such as 1280x720@360Hz on LT9611UXD)
pass validation and wrap modulo 256, misprogramming the MCU timing
register.

[ ... ]

> +static int lt9611c_parse_dt(struct device *dev,
> +			    struct lt9611c *lt9611c,
> +			    struct device_node **dsi0_node,
> +			    struct device_node **dsi1_node)
> +{
> +	struct device_node *dsi0 __free(device_node) =3D
> +		of_graph_get_remote_node(dev->of_node, 0, -1);
> +	if (!dsi0)
> +		return dev_err_probe(dev, -ENODEV, "failed to get remote node for prim=
ary dsi\n");
> +
> +	struct device_node *dsi1 __free(device_node) =3D
> +		of_graph_get_remote_node(dev->of_node, 1, -1);
> +
> +	if (dsi1 && lt9611c->cdata->chip_type =3D=3D CHIP_LT9611C)
> +		return dev_err_probe(dev, -EINVAL, "LT9611C does not support dual DSI\=
n");
> +
> +	if (dsi1)
> +		lt9611c->dual_dsi =3D true;

[Severity: Medium]
Does DT parsing here conflict with lontium,lt9611.yaml?

The binding allows port@1 alone for lontium,lt9611ex and
lontium,lt9611uxd, but lt9611c_parse_dt() fails with -ENODEV if port@0
is absent and assumes a populated dsi1 always means dual_dsi.  Similarly,
lontium,lt9611.yaml omits reset-gpios from required:, while
lt9611c_probe() calls mandatory devm_gpiod_get().  Either the driver
should accept port@1-only and optional reset-gpios, or the binding should
be tightened for these compatibles.

[ ... ]

> +	atomic_set(&lt9611c->fw_cancel, 0);
> +
> +	lt9611c_lock(lt9611c);
> +	lt9611c_config_parameters(lt9611c);
> +	ret =3D lt9611c_block_erase(lt9611c);

[Severity: Medium]
Can lt9611c_fw_upload_prepare() wipe out a cancellation request issued
before atomic_set(&lt9611c->fw_cancel, 0)?

fw_upload_start() marks the upload non-idle before queueing
fw_upload_main(), so firmware_upload_unregister() or sysfs cancel can
call lt9611c_fw_upload_cancel() while prepare() is still computing the
CRC8:

CPU0 (remove / cancel)          CPU1 (system_long_wq)
                                lt9611c_fw_upload_prepare()
                                  crc8(...)
firmware_upload_unregister()
  lt9611c_fw_upload_cancel()
    atomic_set(&fw_cancel, 1)
  flush_work(&fwlp->work)
                                  atomic_set(&fw_cancel, 0) <-- drops cancel
                                  lt9611c_block_erase()

The driver then erases and programs the entire 64 KB flash while
firmware_upload_unregister() stalls in flush_work().  Cancels arriving
during lt9611c_block_erase() are also not checked before prepare()
returns FW_UPLOAD_ERR_NONE.  Checking fw_cancel before erasing and
clearing it only on completion or cleanup avoids losing early cancels.

[ ... ]

> +	lt9611c_data_to_sram(lt9611c);
> +	for (u32 i =3D 0; i < LT_PAGE_SIZE; i++) {
> +		u8 val =3D (i < chunk) ? data[offset + i] : 0xff;
> +
> +		ret =3D regmap_write(lt9611c->regmap, LT9611C_FLASH_DATA, val);
> +		if (ret) {
> +			dev_err(dev, "flash write failed at offset %u+%u\n", offset, i);
> +			return FW_UPLOAD_ERR_RW_ERROR;
> +		}
> +	}
> +
> +	lt9611c_wr_enable(lt9611c);
> +	lt9611c_sram_to_flash(lt9611c, offset);

[Severity: Low]
Could the per-page flash write loop here and the padded CRC8 calculation
in lt9611c_fw_upload_prepare() share helpers with lt9611c_write_data()
and lt9611c_firmware_upgrade()?

The two copies have already diverged: lt9611c_write_data() calls
lt9611c_wr_disable() when done, whereas neither lt9611c_fw_upload_write()
nor lt9611c_fw_upload_cleanup() calls it if an upload aborts before
lt9611c_write_crc().

[ ... ]

> +	lt9611c_reset(lt9611c);
> +
> +	ret =3D lt9611c_upgrade_result(lt9611c, lt9611c->fw_crc);
> +	if (ret)
> +		return FW_UPLOAD_ERR_HW_ERROR;
> +
> +	ret =3D lt9611c_read_fw_version(lt9611c);
> +	if (ret >=3D 0)
> +		dev_info(dev, "firmware upgrade succeeded, version: 0x%04x\n", ret);
> +
> +	return FW_UPLOAD_ERR_NONE;

[Severity: Medium]
Does lt9611c_reset() in lt9611c_fw_upload_poll_complete() leave an active
display blank?

Hard-resetting the live bridge clears all volatile MCU configuration
(video timings, dual-DSI setup, infoframes, and audio), and unlike
lt9611c_bridge_resume(), this path neither restores display state nor
notifies HPD.  In addition, if a sysfs upload fails or is canceled before
lt9611c_write_crc(), lt9611c_fw_upload_cleanup() unlocks the MCU without
calling lt9611c_wr_disable().

[ ... ]

> +	ret =3D lt9611c_parse_dt(dev, lt9611c, &dsi0_node, &dsi1_node);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to parse device tree\n");
> +
> +	lt9611c->reset_gpio =3D devm_gpiod_get(dev, "reset", GPIOD_OUT_HIGH);
> +	if (IS_ERR(lt9611c->reset_gpio))
> +		return dev_err_probe(dev, PTR_ERR(lt9611c->reset_gpio),
> +				     "failed to get reset gpio\n");
> +
> +	ret =3D lt9611c_regulator_init(lt9611c);
> +	if (ret < 0)
> +		return ret;

[Severity: Medium]
Do these two error returns leak dsi0_node and dsi1_node?

lt9611c_parse_dt() transfers ownership of those OF device_node references
to lt9611c_probe(), so returning directly when reset_gpio or regulator
setup fails (including on -EPROBE_DEFER) skips the of_node_put() calls
under err_disable_regulators.

[ ... ]

> +	ret =3D devm_request_threaded_irq(&client->dev, client->irq, NULL,
> +					lt9611c_irq_thread_handler,
> +					IRQF_TRIGGER_FALLING |
> +					IRQF_ONESHOT |
> +					IRQF_NO_AUTOEN,
> +					"lt9611c", lt9611c);

[Severity: Medium]
Should IRQF_TRIGGER_FALLING be omitted here so the driver inherits the
Device Tree trigger type, and should pending HPD interrupts be cleared
before enable_irq()?

In __setup_irq(), passing any IRQF_TRIGGER_MASK bit overrides
irqd_get_trigger_type() from DT.  In addition, both lt9611c_probe() and
lt9611c_bridge_resume() run the 400 ms lt9611c_reset() before the IRQ is
enabled without clearing LT9611C_IRQ_STATUS via LT9611C_IRQ_CLR, so an
HPD interrupt latched low during reset can leave edge-triggered HPD
interrupts wedged.

[ ... ]

> +	lt9611c->bridge.ops =3D DRM_BRIDGE_OP_DETECT |
> +			DRM_BRIDGE_OP_EDID |
> +			DRM_BRIDGE_OP_HPD |
> +			DRM_BRIDGE_OP_HDMI |
> +			DRM_BRIDGE_OP_HDMI_AUDIO;
> +	lt9611c->bridge.type =3D DRM_MODE_CONNECTOR_HDMIA;
> +
> +	lt9611c->bridge.vendor =3D "Lontium";
> +	lt9611c->bridge.product =3D "LT9611C";
> +
> +	lt9611c->bridge.hdmi_audio_dev =3D dev;
> +	lt9611c->bridge.hdmi_audio_max_i2s_playback_channels =3D 8;
> +	lt9611c->bridge.hdmi_audio_dai_port =3D 2;
> +
> +	drm_bridge_add(&lt9611c->bridge);

[Severity: Medium]
Should bridge.supported_hdmi_ver be initialized before drm_bridge_add(),
and does LT9611UXD implement the HDMI 2.0 scrambler callbacks?

Leaving supported_hdmi_ver at HDMI_VERSION_UNKNOWN unconditionally
triggers DRM_WARN("HDMI bridge misses supported HDMI version\n") in
drm_bridge_add() and leaves connector->hdmi.max_tmds_char_rate unset.
For LT9611UXD, advertising 600 MHz TMDS rates and HDMI_VERSION_2_0 also
requires hdmi_scrambler_enable and hdmi_scrambler_disable in
lt9611c_bridge_funcs, or drm_bridge_connector_init() will return -EINVAL.

[ ... ]

> +	lt9611c->fw_upload =3D firmware_upload_register(THIS_MODULE, dev,
> +						      "lt9611c-firmware",
> +						      &lt9611c_fw_upload_ops,
> +						      lt9611c);
> +	if (IS_ERR(lt9611c->fw_upload)) {
> +		ret =3D PTR_ERR(lt9611c->fw_upload);
> +		dev_err(dev, "failed to register firmware upload: %d\n", ret);
> +		goto err_remove_bridge;
> +	}

[Severity: Medium]
Can passing the hardcoded name "lt9611c-firmware" break probe on boards
with more than one LT9611C/EX/UXD chip?

firmware_upload_register() creates /sys/class/firmware/@name and requires
@name to be globally unique, so a second device instance fails with
-EEXIST and aborts probe.  Passing a per-device name such as
dev_name(dev) avoids the collision.

[ ... ]

> +static void lt9611c_remove(struct i2c_client *client)
> +{
> +	struct lt9611c *lt9611c =3D i2c_get_clientdata(client);
> +
> +	firmware_upload_unregister(lt9611c->fw_upload);
> +	disable_irq(client->irq);
> +	cancel_work_sync(&lt9611c->work);
> +	drm_bridge_remove(&lt9611c->bridge);
> +	regulator_bulk_disable(ARRAY_SIZE(lt9611c->supplies), lt9611c->supplies=
);
> +}

[Severity: High]
Does removing the bridge and disabling regulators before
devm_mipi_dsi_detach() cause use-after-destroy of the bridge HPD mutexes?

Both lt9611c_remove() and the err_remove_bridge path in lt9611c_probe()
call drm_bridge_remove() (which calls mutex_destroy() on bridge->hpd_mutex
and bridge->hpd_state_mutex) and regulator_bulk_disable() before devres
runs devm_mipi_dsi_detach().  On component-based DSI hosts such as
Qualcomm MSM, detaching the DSI device unbinds the DRM master and calls
drm_kms_helper_poll_fini() -> drm_bridge_hpd_disable(), locking the
already-destroyed mutexes while the chip is powered off.  Using
devm_drm_bridge_add() and a devm action for regulator disablement (or
detaching DSI first) fixes the teardown order.

> +
> +static int lt9611c_bridge_suspend(struct device *dev)
> +{
> +	struct lt9611c *lt9611c =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	disable_irq(lt9611c->client->irq);
> +	cancel_work_sync(&lt9611c->work);
> +
> +	mutex_lock(&lt9611c->mcu_lock);
> +	gpiod_set_value_cansleep(lt9611c->reset_gpio, 1);
> +	ret =3D regulator_bulk_disable(ARRAY_SIZE(lt9611c->supplies), lt9611c->=
supplies);

[Severity: Medium]
Can lt9611c_bridge_suspend() race with an asynchronous sysfs firmware
upload on system_long_wq?

fw_upload_start() queues fw_upload_main() on non-freezable
system_long_wq, and suspend powers off the chip without recording a
suspended state or synchronizing with firmware upload:

CPU0 (suspend)                  CPU1 (system_long_wq)
                                lt9611c_fw_upload_prepare()
                                  crc8(...)
lt9611c_bridge_suspend()
  mutex_lock(&mcu_lock)
  gpiod_set_value...(reset, 1)
  regulator_bulk_disable(...)
  mutex_unlock(&mcu_lock)
                                  lt9611c_lock()
                                  lt9611c_block_erase() <-- unpowered chip

The upload then runs I2C/flash writes and lt9611c_reset() against a
powered-off chip and suspended I2C bus (and lt9611c_bridge_resume()
enables regulators outside mcu_lock).  Tracking suspended state under
mcu_lock and rejecting or synchronizing active uploads during suspend
avoids this.

[ ... ]

> +static int lt9611c_bridge_resume(struct device *dev)
> +{
> +	struct lt9611c *lt9611c =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	ret =3D regulator_bulk_enable(ARRAY_SIZE(lt9611c->supplies), lt9611c->s=
upplies);
> +	if (ret) {
> +		dev_err(lt9611c->dev, "regulator bulk enable failed\n");
> +		return ret;
> +	}
> +
> +	mutex_lock(&lt9611c->mcu_lock);
> +	lt9611c_reset(lt9611c);
> +	mutex_unlock(&lt9611c->mcu_lock);
> +
> +	enable_irq(lt9611c->client->irq);
> +
> +	/*
> +	 * Re-read HPD after reset so cable changes during suspend are not
> +	 * missed. lt9611c_detect_hpd() acquires mcu_lock internally.
> +	 */
> +	drm_bridge_hpd_notify(&lt9611c->bridge,
> +			      lt9611c_detect_hpd(lt9611c, 0));
> +
> +	return 0;
> +}

[Severity: Medium]
As reported by Dmitry Baryshkov on v7 [2], can system suspend and resume
silently drop HPD changes or leave the display unconfigured?

drm_mode_config_helper_suspend() clears bridge->hpd_cb via
drm_bridge_hpd_disable() until drm_mode_config_helper_resume() re-enables
HPD.  On DRM drivers that resume modesetting in .complete (such as msm),
lt9611c_bridge_resume() runs first in .resume while bridge->hpd_cb is
still NULL, so drm_bridge_hpd_notify() drops the event.  Conversely,
without a PM device link ordering lt9611c before the DRM device, drivers
that call drm_mode_config_helper_resume() in .resume can run
lt9611c_bridge_atomic_enable() while the bridge is still powered off,
after which lt9611c_bridge_resume() resets the chip and wipes the display
state.

[1] https://lore.kernel.org/r/r36vjnld2b3luf4ogzdkdnj4fmq3anlkvhuunfr3fshrl=
22kd4@wv5vkz5f2hio
[2] https://lore.kernel.org/r/4t3bar2svwex4wojumql2t66ivtj6bsxnt7pgmygnc7og=
4zquh@fs7wdd4k4cjp

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-lt9611c-v7=
-v21-0-b0af163803fd@oss.qualcomm.com?part=3D2

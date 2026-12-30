Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4791606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XrghcnBu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1DF0110EB3D;
	Wed, 30 Dec 2026 10:34:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 072C010EB3D
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:34:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 522886020D;
 Wed, 30 Dec 2026 10:34:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4B011F000D9;
 Wed, 30 Dec 2026 10:34:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798626892;
 bh=hQAd1TzqRRyJldoxZO04tyon5H37pv5B6TpMET5W1aY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XrghcnBuAOIMHdwC8UJaUCJd6a3P4FpFcrsbNIpiNJRUfobV3A+yi+HZgbFoZ5M19
 3qgtGq7/Oy4YWwKjCBVRbtdHDZpqpxZYGc/pn+bXy+iykBbqPjtGhOKxZnn1mjFLDg
 UXoFI/jqtsI136nZYQtvOltkoaZsRyzzT2psiCbOqQNDptyKT/D+P0v4OwMyuf/DYc
 KBstrJb2AHFY+Zrqe5kyCJV/ToL7FKQPLNnBCKE6iV8djGFTK8xr9bnuIqZJeu1NO2
 qXycEzBC6zg7bxHOizzW9856xT78Xr0lNvkX9qxHvJYN/N5BM19Fh5BVA1A2P4RFCo
 A/z5CALzeUIaA==
Message-ID: <sashiko-outbox-292701@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] arm64: dts: qcom: add the Radxa rCore-Q8280 module
To: "Xilin Wu" <sophon@radxa.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-b4-ps786-dts-v1-3-75d7b44a4204@radxa.com>
References: <20261230-b4-ps786-dts-v1-0-75d7b44a4204@radxa.com>
 <20261230-b4-ps786-dts-v1-3-75d7b44a4204@radxa.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 10:34:51 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] arm64: dts: qcom: pmc8280c-thermal overwrites critical trip1,
  breaks cooling
- [Medium] arm64: dts: qcom: pmk8280_rtc omits status okay, leaving PMIC
  RTC disabled
- [Medium] arm64: dts: qcom: iris omits status okay, leaving video codec
  disabled
- [Low] arm64: dts: qcom: gpio-leds non-generic name and deprecated
  label
--

commit ead68c5f6329f4620f42beb08fec07984cd54a22
Author: Songjun Li <lisongjun@radxa.com>

arm64: dts: qcom: add the Radxa rCore-Q8280 module

This commit adds the base devicetree include for the Radxa rCore-Q8280
SC8280XP system-on-module, describing its on-module PMIC regulators,
thermistors, debug UART, EEPROM, GPU, and remote processors.

> diff --git a/arch/arm64/boot/dts/qcom/sc8280xp-radxa-rcore-q8280.dtsi b/a=
rch/arm64/boot/dts/qcom/sc8280xp-radxa-rcore-q8280.dtsi
> new file mode 100644
> index 0000000000000..04d1e14f70c31
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/sc8280xp-radxa-rcore-q8280.dtsi

[ ... ]

> +	gpio-leds {
> +		compatible =3D "gpio-leds";
> +		pinctrl-0 =3D <&user_led>;
> +		pinctrl-names =3D "default";
> +
> +		user-led {
> +			label =3D "som::blue:status";
> +			color =3D <LED_COLOR_ID_BLUE>;
> +			function =3D LED_FUNCTION_STATUS;
> +			gpios =3D <&tlmm 4 GPIO_ACTIVE_HIGH>;
> +			linux,default-trigger =3D "heartbeat";
> +		};
> +	};

[Severity: Low]
Should this node use the generic name leds instead of gpio-leds, and drop t=
he
deprecated label property?

In led_parse_fwnode_props(), the presence of label causes an early return so
color and function are ignored, registering the LED with the malformed
"som::blue:status" name.

[ ... ]

> +		pmc8280c-thermal {
> +			cooling-maps {
> +				map0 {
> +					trip =3D <&pmc8280c_alert1>;
> +					/* Throttle X1C cores to 2496MHz at 105C */
> +					cooling-device =3D <&cpu4 5 5>,
> +							 <&cpu5 5 5>,
> +							 <&cpu6 5 5>,
> +							 <&cpu7 5 5>;
> +				};
> +			};
> +
> +			trips {
> +				pmc8280c_alert0: trip0 {
> +					temperature =3D <95000>;
> +					hysteresis =3D <0>;
> +					type =3D "passive";
> +				};
> +
> +				pmc8280c_alert1: trip1 {
> +					temperature =3D <105000>;
> +					hysteresis =3D <0>;
> +					type =3D "passive";
> +				};
> +			};
> +		};

[Severity: High]
Does reusing the node name trip1 overwrite the 115C shutdown trip from
sc8280xp-pmics.dtsi and leave the 105C throttling map unreachable?

DTC merges child nodes by name, so trip1 replaces the inherited 115000 mC
shutdown trip.  qpnp_tm_configure_trip_temp() then passes THERMAL_TEMP_INVA=
LID
on the failed thermal_zone_get_crit_temp() lookup, leaving abrupt hardware
Stage 2 power-off active at 110C (or 105C on GEN2 rev2).

Because pmc8280c_temp_alarm has no io-channels ADC binding,
qpnp_tm_update_temp_no_adc() only reports discrete steps (92C at Stage 1 un=
der
THRESH_MIN, or 97C even with a 115C shutdown trip).  Reported temperature
never reaches 105C before Stage 2 cuts power, so map0 never throttles cpu4-=
7.

Keeping the 115C shutdown trip under its own node name and matching the
passive trip to what the sensor reports (or wiring its die-temp ADC channel)
would avoid this.

[ ... ]

> +&iris {
> +	firmware-name =3D "qcom/vpu/vpu20_p4_gen2_s6.mbn";
> +	memory-region =3D <&pil_video_mem>;
> +};

[Severity: Medium]
Is status =3D "okay" missing on &iris?

sc8280xp.dtsi marks iris disabled by default, so without enabling it here t=
he
video codec never probes while the 7 MiB no-map pil_video_mem carveout rema=
ins
unused.

[ ... ]

> +&pmk8280_rtc {
> +	qcom,uefi-rtc-info;
> +};

[Severity: Medium]
Should &pmk8280_rtc also set status =3D "okay"?

sc8280xp-pmics.dtsi marks pmk8280_rtc disabled by default, so without enabl=
ing
it here the qcom,uefi-rtc-info property has no effect and the module has no
working PMIC RTC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-b4-ps786-d=
ts-v1-0-75d7b44a4204@radxa.com?part=3D3

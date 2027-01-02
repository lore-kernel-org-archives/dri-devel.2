Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16C03606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 08:28:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=MaABwwuH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7290D10E0C4;
	Sat,  2 Jan 2027 08:28:00 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E914810E0C4
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 08:27:53 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798878471; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:dbg3YsVYyBvQ3yqlbbbGhs3TdLJh
 GCnIOpD61leRyDTW4/DP6WIES1snv5sBDbnF4z9+oWR/1JFwS06RvZMQlBW+rE3clqH/1/GoXNE
 v0I4bJPksPF4TAgZ+h9clI05aCJSdHvX4J5fzccwEmovro6lr1Qd2WGBxivX7lEmVNYUV5rK5KU
 yPFHdybUzQg1Xb7B1pSwFJMC3AMNyAXlOtcNC1BAuLOBqsvopYeNRl0BLEBNS+4d64oKaDLGorZ
 nvqZ1An2h97KF0TJn/XFuYkcANX4kezp55or6afF3R7ecdxVHpFrNOXA3rqjFK+8IQfgUtlS5zs
 7P+bIlWbsyeNug==;
Message-Instance: m=1; h=sha256: gZcc/4t9Fr8u0SXGQmllmMYKPnEKeajze5H2Xno88KM=:
 GfUJvvhxSiPGrIAcTywdx8FRSRhvnWtFRjUuASoRs90=, sha512:
 RLpkZ7puP+CnQfzhLFPCmHGzDZ6xcBvRe1XydRKPbOuLSRed0LWGB8m4b/fjwftlOLbZYUyh5QtkuFZa7y0+Pw==:
 eX0C2pj04N8s5m+UzP1KE4UK9DSsHI1p5gqZLQ3U3OSK6YXJSrPum9qzfwayQvf4ex6weKN4UOFVPnRhJKZpyw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1798878431; x=1799483231; i=deller@gmx.de;
 bh=rr433YB3wTOXIJQGaJiJFXMmKxAF1zlbfY/ViRZpaVU=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=MaABwwuHyjQiYasjKZjBx4a1/PB0GKYpWWAySi2HK/qiRpIiyER5fBiZO9XVCQAk
 03115zMea+g8ML8hIDY7FgOw+YD3A3motQdPuBq8RhqSDUkESwx2pXz/zsh2jFtF4
 EPGdVXhnC4x2OvjmVCTfu7QCfce12sB8LRbCPtvRqIgnhAEBpOwWquAZk87I7/AHB
 L2RQBF7vFvp14L3KjMxLhLbR1I/BlJhgJW9+KjFBTinws7px7zKtvlHDFH1hIecPU
 4UWQOEKoDq+y8X2+sb6vbofamvmz2wg4yjKXJvZi4Uwq1EyhW/Np+wBYqOERsPvUP
 1RGX6mmQaI3eUAW4mQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MEm27-1xVIOr3Afz-00FGzd; Sat, 02
 Jan 2027 09:27:10 +0100
Message-ID: <e375563d-b3e1-490a-b2b1-3bbbb91c4556@gmx.de>
Date: Sat, 2 Jan 2027 09:27:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] vt: don't draw cursor on a hidden console on font
 changes
To: Tyler Ross <ardentsynapse@vinculumcloud.com>,
 Helge Deller <deller@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Andrew Morton
 <akpm@linux-foundation.org>, Antonino Daplas <adaplas@pol.net>,
 Thomas Zimmermann <tzimmermann@suse.de>, linux-serial@vger.kernel.org,
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20270101-hidden-console-cursor-v1-0-d30c9bbfb709@vinculumcloud.com>
 <20270101-hidden-console-cursor-v1-1-d30c9bbfb709@vinculumcloud.com>
 <aziIpQXvSy-dWdmk@carbonx1>
 <cf235c76-6478-4ba2-b019-c52e9659db30@app.fastmail.com>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <cf235c76-6478-4ba2-b019-c52e9659db30@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:uBeTaTWVtGpXWzD+OPJpf3hzV4QAsDkYx9mrohAvseQsQ1GNPDA
 5e88Bo7Jgdl6JJSA3YSev62Dut4SebLIYi+CR2Iq391ETuwEfMUxoZbe6GmZlMjrLOHd87x
 YRFe2L82DD9q62o6o7dxocsSibrjgxQus13B+eqqqzGqWBtAF1XtB1Y/mwlRNf28FnjM4hF
 +eX14qeRVxLsaSMlPnD9w==
UI-OutboundReport: notjunk:1;M01:P0:/xE9lrY0aqc=;0IkRwQAamT8F7EIxF8imYBhOSyF
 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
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 1/2/27 07:44, Tyler Ross wrote:
> On Sat, 02 Jan 2027 06:18:29 +0100, Helge Deller wrote:
>> Instead of adding a new function, doesn't this patch has the same effec=
t: ?
>>
>> diff --git a/drivers/tty/vt/vt.c b/drivers/tty/vt/vt.c
>> index 58ccb27d7ea2..0094f8d31c3a 100644
>> --- a/drivers/tty/vt/vt.c
>> +++ b/drivers/tty/vt/vt.c
>> @@ -994,8 +994,10 @@ static void hide_cursor(struct vc_data *vc)
>>   	if (vc_is_sel(vc))
>>   		clear_selection();
>>  =20
>> -	vc->vc_sw->con_cursor(vc, false);
>> -	hide_softcursor(vc);
>> +	if (con_is_visible(vc)) {
>> +		vc->vc_sw->con_cursor(vc, false);
>> +		hide_softcursor(vc);
>> +	}
>>   }
>>  =20
>>   static void set_cursor(struct vc_data *vc)
>=20
> Yes, that's a simpler choice, it also covers the 2nd patch because
> putconsxy() calls hide_cursor(). I tried exactly that at first, however
> it breaks a single case: redraw_screen() changes vc_display_fg before it
> calls hide_cursor(old_vc). The old console already counts as hidden and
> its soft cursor will stay in the text.
>=20
> Here's what the LLM says:
> How it shows with your diff: soft cursor on, and a VT_PROCESS program th=
at
> prints before VT_RELDISP. Afterwards the highlighted cell stays on the o=
ld
> console, and its character overwrites one on the new console. Mainline
> handles this case correctly.
>=20
> Hiding the old cursor before the switch fixes it. Diff below.
>=20
> What was tested: in QEMU only, font change, /dev/vcsa, normal switch and
> VT_PROCESS switch. The LLM wrote the tests and helped with the analysis
> and this diff.
>=20
> Would you be fine with the moved call, as a single v2 patch?

Yes.

Helge


> If so, I'll add you to the Suggested-by.
>=20
> diff --git a/drivers/tty/vt/vt.c b/drivers/tty/vt/vt.c
> index e949c84..1bc100c 100644
> --- a/drivers/tty/vt/vt.c
> +++ b/drivers/tty/vt/vt.c
> @@ -997,8 +997,10 @@ static void hide_cursor(struct vc_data *vc)
>   	if (vc_is_sel(vc))
>   		clear_selection();
>  =20
> -	vc->vc_sw->con_cursor(vc, false);
> -	hide_softcursor(vc);
> +	if (con_is_visible(vc)) {
> +		vc->vc_sw->con_cursor(vc, false);
> +		hide_softcursor(vc);
> +	}
>   }
>  =20
>   static void set_cursor(struct vc_data *vc)
> @@ -1089,9 +1091,10 @@ void redraw_screen(struct vc_data *vc, int is_swi=
tch)
>   			return;
>   		if (!con_is_visible(vc))
>   			redraw =3D 1;
> +		/* hide_cursor() skips a console that is no longer visible. */
> +		hide_cursor(old_vc);
>   		*vc->vc_display_fg =3D vc;
>   		fg_console =3D vc->vc_num;
> -		hide_cursor(old_vc);
>   		if (!con_is_visible(old_vc)) {
>   			save_screen(old_vc);
>   			set_origin(old_vc);


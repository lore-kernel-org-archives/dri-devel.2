Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B5C5606A321
	for <dri-devel@archiver.kernel.org>; Sat, 28 Nov 2026 12:47:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PtINA/X1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE5F810E73B;
	Sat, 28 Nov 2026 12:47:28 +0000 (UTC)
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com
 [209.85.222.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3566F10E6B5
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 12:47:23 +0000 (UTC)
Received: by mail-qk1-f179.google.com with SMTP id
 af79cd13be357-93f3c616c84so694897785a.1
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 04:47:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795870042; cv=none;
 d=google.com; s=arc-20260327;
 b=l8/sBVFP8JU0u57Li7YBB7QZBhFfSB3tYsD4WC2/ddUExhJ57+gB+QIaLyW0GVgdz4
 CAUUKlQU9xys+DSh4/vqvDH4kVjgk2QxlZsEhlYTXSbzhyKw3YOzDxnuHXBg/70915EL
 2wG6j7WpCkEM2NsjpWVaS297tjJUwJ0vn3lX6XbaqA1yHEf3/hcAb6cQ/L19HLwUKboI
 AFvIFeGwLDLfiFZ0BCZxUxqU+6H9mXK8YAA6k87FS5GF1abxPgZYX31vTM/usQSq5VI5
 u6vyA/1ZqV2px6KPsyYWxJ9XTWJDqE/Qq4g4qxOijJuEriqwiywUYFYUZQvlc05e0ve3
 I/Mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=rYecEGH2/8QLU6ICTjxFNFwVGEvUl5Te2zyk3KgiCIA=;
 fh=BElsw3vGdGP3XRzKen/u6AoiWr9MOKC6eaGAX5n0uAU=;
 b=HDcMUaG9UezJ2clAr39EyH4dcX5WSS1yu2VBf4UmjVvAIdle8OBNufh8YuPsZ7ObME
 nR/GveZzcSvuadicY8HqDaV6EaRVxTN7VsEI5h6W9BvHyU2g3AFxLxsgTvN+kkijFXsg
 vG/JI3nqGa7bAVk/Fx6A4isSh7FZE3+PUb+s6qaDpiEvsKHOjR9TB2Eb/nsgMrOhnICz
 +SohS4PKHAMUMQgJt4LkB/8gB6vBYDbexrq4DIdXBKn+6YX73WD8ZmbVOieOKOT7sQXi
 KO1Vo1+abdBXBN76Ax0pLHieqOPZnebe/dmI8ScUd+Nd/yO33hW8yZWI4/e+2YDSHDvj
 Uc4w==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795870042;
 x=1796474842; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rYecEGH2/8QLU6ICTjxFNFwVGEvUl5Te2zyk3KgiCIA=;
 b=PtINA/X18jKgZrm5ufG7TRWmKm4qk5rtao+B0rHEquny6FwqhNm9Sk+UYTGvQigiXb
 mXsg8KtpA5261DqlzJQbT+vV+rR1ZYMye4IBISOo5iB2ZSqS4/3dn/Ny3xOaTLJrFq3y
 zANoXkFOucrCUd37PD7CtbtzYgZpRs6D0aoG3b+ayra4v36rrrMS/She1paVtzWPx8Cj
 WkWjb4BPz+UJxCXGUCbLGislz94hyUMZqHg98lKlyyaa/pW40V+CoXeNcJuvyZMU7mtO
 fj5xA00tgjF9uI0ezClUp/avwTAEj7sk/rb/r4wjdE0zWNDKx0UJQDe+0r9dEZYz3Vdd
 pVHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795870042; x=1796474842;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rYecEGH2/8QLU6ICTjxFNFwVGEvUl5Te2zyk3KgiCIA=;
 b=paNdASLF5qOKdcVzZrWAFfw3LIedbotUkgBi9tP56AU6m1ea+s8hzk/eY+ckuFJFjk
 qDK09ppfB06PAUGsCC3GUxm2ZRnVnTo0ezv7bAm/5rtRB8w7TyxKUAIZ0sEiYfgbSCpN
 rYEkcznyav/mnJ8Xj7NZUvHkNpB2ZJMho461ceiuX3Nz61D5qDsAsjM8s7e2i2YxxDUi
 I2GbOrFGAYscTWwf4+p7CWPtr7oQ2p7LJ9143H/gNNsgyt2omOD4Zb/YeaQi01b9MOTC
 jMjGDEwkT34a1xkozNy/JT97Bv9JdpKhubaujstTOOknlQNacxPezFVrdul92m7EKY2G
 hEeA==
X-Forwarded-Encrypted: i=1;
 AL+hErFtNeXVnc7zOsnFi/umTQBxsu7uh3aKWxbMkDt1Tpsx+WIeVJdQ1w+0U4jJIkXWzcZXy7x3dXaOD7A=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9VPs2QeOjLHzCYiRzOoRqrVeBzOi5TJcSEXkT8VeLZ8CFlN0cb
 HOD2Jb2iCfZp8+jSCdsJ7cjMXQpDRR+qmURyHpIPvVqDOIu9aL6qWtfIPXn/MhXZ4OtuiujHhXj
 bkGm9FUJPChXPaVkZfIUL0L7T/1+AxsJi48aE66l5CvpLTBBjh9ZMOHO3/A==
X-Gm-Gg: AZFdTZcJ9Y7/ipVU4hrZcrf6X5aRbTtnqMM41aCYrzprYGIXpU37kjL48AaBJo8QLnl
 DYcsv/7GUZ84fHAD4n5TiyZTM7hlRyusE2Ps7MrWfNTgYAiNdXYEW88mEzT79fQqTbEhTm+B06U
 oEn6qUb6Bm2Oo3hdNrzTi0L8/tkkJLRbDe+fV9DB5zqG9cdxU6dCcm5nudOTlynl2K19PeT/VZD
 JHPytj6sZT+gWYQNgkTC/llKvT02V5K3KoouZnqZd6qhkxDz/zWKWhENFIKs71gvn4A3UsWchlw
 0tA050HUKseGZQpAkiHO0rr6tmLjbXJLjKgR1ZTHCDHWzh6YVxx40nx9DqBDqv+No2PI4dyj7lr
 1XKMkZJ9DPmXsDUVAIS2OwdWrkWd5dfXM0sKR316Rp2/aop+XF62ErWOVlS4cR1CFmSjZ1rUJJA
 1wONRLxcjZNLcClPRHJgM=
X-Received: by 2002:a05:620a:2685:b0:945:c4b9:3de2 with SMTP id
 af79cd13be357-949bab3e44bmr4797027885a.73.1795870042110; Sat, 28 Nov 2026
 04:47:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120-ethosu-fixes-v5-0-52d459acdb84@kernel.org>
 <20261120-ethosu-fixes-v5-8-52d459acdb84@kernel.org>
In-Reply-To: <20261120-ethosu-fixes-v5-8-52d459acdb84@kernel.org>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sat, 28 Nov 2026 13:47:11 +0100
X-Gm-Features: Aa3M54qpbAQbDlEgPyrcTk_PogN89shWh1HvSZaSgocnlIamF2kUnd8sMgtnawg
Message-ID: <CAPsqS2RB-Dejz+L6joynr6DmbXE9nyADOAutwWCsT2hiKedWkg@mail.gmail.com>
Subject: Re: [PATCH v5 08/19] accel: ethosu: Validate all feature map tiles
To: "Rob Herring (Arm)" <robh@kernel.org>
Cc: Oded Gabbay <ogabbay@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Rob,

On Fri, Nov 20, 2026 at 3:58=E2=80=AFPM Rob Herring (Arm) <robh@kernel.org>=
 wrote:
>
> The command-stream validator checked only the final feature-map
> coordinate. For tiled tensors, this can leave an earlier tile base
> address unchecked even though the operation accesses it.
>
> Check the final coordinate of every tile touched by an operation. Also
> treat U65 feature maps as 2x2 tiled: its precision rounding bits are not
> the U85 storage encoding.
>
> Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
> ---
> v5:
>  - No changes.
>
> v4:
>  - NHCWB16 feature maps may be vertically tiled. Account for tile 0's
>    maximum Y coordinate when calculating the feature map bounds.
>
> v3:
>  - Fix for storage mode 0 intermediate tile calculations
>
> v2:
>  - no changes
> ---
>  drivers/accel/ethosu/ethosu_gem.c | 147 ++++++++++++++++++++++++++++++--=
------
>  1 file changed, 119 insertions(+), 28 deletions(-)
>
> diff --git a/drivers/accel/ethosu/ethosu_gem.c b/drivers/accel/ethosu/eth=
osu_gem.c
> index 9a66d8439408..11f41382dc5d 100644
> --- a/drivers/accel/ethosu/ethosu_gem.c
> +++ b/drivers/accel/ethosu/ethosu_gem.c
> @@ -444,6 +444,96 @@ static u64 feat_matrix_length(struct ethosu_device *=
edev,
>         return addr;
>  }
>
> +static int feat_matrix_check_location(struct ethosu_device *edev,
> +                                     struct ethosu_validated_cmdstream_i=
nfo *info,
> +                                     struct cmd_state *st, struct feat_m=
atrix *fm,
> +                                     enum feat_matrix_type type, u32 x, =
u32 y,
> +                                     u32 c, bool ofm, u64 *max_len)
> +{
> +       u64 len;
> +
> +       len =3D feat_matrix_length(edev, info, st, fm, type, x, y, c, ofm=
);
> +       if (len =3D=3D U64_MAX)
> +               return -EINVAL;
> +
> +       *max_len =3D max(*max_len, len);
> +       return 0;
> +}
> +
> +static int feat_matrix_size(struct ethosu_device *edev,
> +                           struct ethosu_validated_cmdstream_info *info,
> +                           struct cmd_state *st, struct feat_matrix *fm,
> +                           enum feat_matrix_type type,
> +                           u32 x, u32 y, u32 c, bool ofm, u64 *max_len)
> +{
> +     u32 storage =3D ethosu_is_u65(edev) ? 0 : fm->precision >> 14;

Not something this patch introduces, but an OFM with storage none (3)
ends in the default case of feat_matrix_length() and is rejected. The
U85 TRM (3.6.5, write_ofm) allows it: nothing is written and the result
stays in the accumulator. Vela uses it when it splits an operator over
several operations. Could it be handled like chained storage?

Future optimizations in Mesa will need this fixed.

Thanks,

Tomeu

package resource

import (
	"github.com/BitMancers/Portigo/internal/utils"
)

func RandomMacAddress() string {
	randStr := utils.RandStringRunes(12)
	out := make([]rune, 17)
	for i := range 6 {
		out[i*2] = rune(randStr[i*2])
		out[(i*2)+1] = rune(randStr[(i*2)+1])
		if i < 5 {
			out[(i*2)+2] = ':'
		}
	}
	return string(out)
}
